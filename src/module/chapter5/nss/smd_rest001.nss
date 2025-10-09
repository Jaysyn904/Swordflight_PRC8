//OnRest Script for the module.
//For Reference:
//REST_EVENTTYPE_REST_CANCELLED
//REST_EVENTTYPE_REST_FINISHED
//REST_EVENTTYPE_REST_INVALID
//REST_EVENTTYPE_REST_STARTED

#include "nw_i0_generic"
#include "prc_inc_util"

object oMod=GetModule();
effect eBlind=ExtraordinaryEffect(EffectBlindness());
effect eSnore=EffectVisualEffect(VFX_IMP_SLEEP);

//Use to trigger an ambush if oVictim (presumably a PC),
//tries to rest in a dangerous area.
void LaunchAmbush(object oVictim)
 {
  SetLocalInt(oMod,"AMBUSH",TRUE);
  SetLocalLocation(oMod,"PCLOC",GetLocation(oVictim));
  SetLocalString(oMod,"AMBUSHAREA",GetTag(GetArea(oVictim)));
  SetLocalInt(GetArea(oVictim),"AMBUSHCOUNT",GetLocalInt(GetArea(oVictim),"AMBUSHCOUNT")+1);

  if (!GetHasFeat(FEAT_KEEN_SENSE,oVictim))
   {
    ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSnore,oVictim,2.5);
   }

  ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBlind,oVictim,2.5);
  DelayCommand(2.3,AssignCommand(oVictim,ClearAllActions()));
  DelayCommand(2.4,SetTime(GetTimeHour()+1,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond()));
  DelayCommand(2.5,ExecuteScript("s_ambush001",OBJECT_SELF));
 }

void StandardRest(object oRester)
 {
  SetLocalInt(oMod,"AMBUSH",FALSE);

  if (!GetHasFeat(FEAT_KEEN_SENSE,oRester))
   {
    ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSnore,oRester,29.0);
   }

  ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBlind,oRester,29.0);
 }

/*void RemoveWeapons(object oPC, location lLoc, object oDump)
{
 int nSlot;

 object oItem=GetFirstItemInInventory(oPC);
 int nType=GetBaseItemType(oItem);

 while(oItem != OBJECT_INVALID)
  {
   if(IPGetIsMeleeWeapon(oItem) || IPGetIsRangedWeapon(oItem)
      || nType==BASE_ITEM_SHURIKEN || nType==BASE_ITEM_THROWINGAXE || nType==BASE_ITEM_DART)
    {
     CopyObject(oItem,lLoc,oDump);
     DestroyObject(oItem);
    }

   oItem=GetNextItemInInventory(oPC);
   nType=GetBaseItemType(oItem);
  }

 for(nSlot=INVENTORY_SLOT_HEAD; nSlot <= INVENTORY_SLOT_BOLTS; nSlot++)
  {
   oItem=GetItemInSlot(nSlot,oPC);

   if(IPGetIsMeleeWeapon(oItem) || IPGetIsRangedWeapon(oItem)
      || nType==BASE_ITEM_SHURIKEN || nType==BASE_ITEM_THROWINGAXE || nType==BASE_ITEM_DART)
    {
     CopyObject(oItem,lLoc,oDump);
     DestroyObject(oItem);
    }
  }
}*/


void main()
{
 object oPC=GetLastPCRested();
 object oArea=GetArea(oPC);
 int nLevel=GetHitDice(oPC);
 object oZar=GetObjectByTag("zarala001");
 int nType=GetLastRestEventType();
 int nRest=GetLocalInt(oMod,"RESTYES");
 int nRnd=d10();
 string sArea=GetTag(oArea);
 string sAreaID=GetStringRight(sArea,3);
 int nDiff=GetGameDifficulty();
 int nHard=FALSE;
 float fQuest=GetLocalFloat(oMod,"MAINQUEST");
 vector vPC=GetPosition(oPC);
 float fHeight=vPC.z;
 /*int nMod=GetLocalInt(oMod,"RAIDLESS");
 int nRSQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_rsinn");
 int nACount=GetLocalInt(GetArea(oPC),"AMBUSHCOUNT");
 int nBRQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_broadfoot");

 if (nACount > 7)
  nACount=7;*/

 if (nDiff==GAME_DIFFICULTY_DIFFICULT || nDiff==GAME_DIFFICULTY_CORE_RULES || nDiff==GAME_DIFFICULTY_NORMAL)
  {
   nHard=TRUE;
  }

 if (nType == REST_EVENTTYPE_REST_CANCELLED)
  {
   effect ePC=GetFirstEffect(oPC);

    while(GetIsEffectValid(ePC))
    {
     int nEftype1=GetEffectType(ePC);
     int nEftype2=GetEffectSubType(ePC);

     if (nEftype1==EFFECT_TYPE_BLINDNESS && nEftype2==SUBTYPE_EXTRAORDINARY)
      {
       RemoveEffect(oPC, ePC);
      }

     ePC=GetNextEffect(oPC);
    }
  }

 if (nType == REST_EVENTTYPE_REST_FINISHED && GetLocalInt(oMod,"AMBUSH")==FALSE)
  {
   SetTime(GetTimeHour()+8,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
   SetLocalFloat(oMod,"ALCOHOL",0.0);
   SetLocalInt(oMod,"MEAL",FALSE);

   if (GetHasFeat(FEAT_KEEN_SENSE,oPC))
    FloatingTextStringOnCreature("You wake refreshed, having spent some hours in the reverie of the elves.",oPC);

   else
    FloatingTextStringOnCreature("You wake refreshed, having slept peacefully for some hours.",oPC);
  }

 if (nType == REST_EVENTTYPE_REST_STARTED)
  {
   if (GetIsDead(oZar) || GetHasEffect(EFFECT_TYPE_PETRIFY,oZar))
    {
     if (sArea != "ar_utilzone002")
      {
       AssignCommand(oPC,ClearAllActions());
       FloatingTextStringOnCreature("You cannot rest now. Zarala will be irretrievably dead by the time you awake.",oPC);
      }

     else
      StandardRest(oPC);
    }

   else if (GetLocalInt(oPC,"ACTIVEMAGIC")==1)
    {
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("You cannot rest now. Your special magical protections will have worn off by the time you awake.",oPC);
    }

   else if (GetLocalInt(oArea,"INN")==TRUE && nRest==FALSE)
    {
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("You cannot rest anywhere in the inn, only in a room you have purchased.",oPC);
    }

   else if (sArea=="ar_udvmpr001")
    {
     if (GetLocalInt(oArea,"VCOUNT") < 7)
      {
       AssignCommand(oPC,ClearAllActions());
       FloatingTextStringOnCreature("You cannot rest in this dungeon with its masters still active.",oPC);
      }

     else
      StandardRest(oPC);
    }

   /*else if (fQuest > 3.2 && sArea != "ar_final002")
    {
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("It would not do to rest in the middle of an ongoing battle with this dragon.",oPC);
    }

   else if (GetStringLeft(sArea,8)=="ar_wrinn" && nRest==FALSE)
    {
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("You cannot rest anywhere in the inn, only in a room you have purchased.",oPC);
    }

   else if (GetStringLeft(sArea,11)=="ar_fcave002" && GetLocalInt(GetObjectByTag("ar_fcave002"),"DEADCATS") < 2)
    {
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("It would not be safe to rest in these caves while foes are still active in them.",oPC);
    }

   else if (GetStringLeft(sArea,11)=="ar_hcave001")
    {
     if (GetEncounterActive(GetObjectByTag("enc_goblin201")) || GetEncounterActive(GetObjectByTag("enc_goblin202"))
         || GetEncounterActive(GetObjectByTag("enc_goblin203")) || GetEncounterActive(GetObjectByTag("enc_goblin204"))
          || GetEncounterActive(GetObjectByTag("enc_goblin205")))

      {
       AssignCommand(oPC,ClearAllActions());
       FloatingTextStringOnCreature("It would not be safe to rest in this cave while foes are still active in it.",oPC);
      }

     else
      {
       StandardRest(oPC);
      }
    }

   else if (GetStringLeft(sArea,11)=="ar_elftower" && GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_elftower") < 4)
    {
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("It would not be safe to rest in or near the elven tower while undead horrors still haunt it.",oPC);
    }*/

   //Increase chance that amubush fails to launch if difficulty is easy, or has already occurred in exterior area
   else if (nHard==FALSE && d2()==2)
    {
     StandardRest(oPC);
    }

   /*else if (!GetIsAreaInterior(GetArea(oPC)) && nACount > 0 && d10() < 8)
    {
     StandardRest(oPC);
    }

   else if (!GetIsAreaInterior(GetArea(oPC)) && nACount > 1 && d10() < 6)
    {
     StandardRest(oPC);
    }

   else if (!GetIsAreaInterior(GetArea(oPC)) && nACount > 2 && d20() < (12+nACount))
    {
     StandardRest(oPC);
    }

   else if (sArea=="ar_udarka001" || sArea=="ar_udarkc007")
    {
     StandardRest(oPC);
    }

   else if (GetStringLeft(sArea,8)=="ar_cavea" && GetLocalInt(oMod,"FREERESTA")==FALSE)
    {
     SetLocalInt(oMod,"FREERESTA",TRUE);
     StandardRest(oPC);
    }

   else if (sArea=="ar_udarka014" && GetLocalInt(oArea,"RESTYES")==FALSE)
    {
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("It would be unwise to rest here while ignoring the other occupants of this area. Perhaps speaking to them first would be called for",oPC);
    }

  else if (sArea=="ar_udarkb006" || sArea=="ar_udarkb007")
    {
     if (GetLocalInt(oMod,"SVRFBURYCOUNT") < 10)
      {
       AssignCommand(oPC,ClearAllActions());
       FloatingTextStringOnCreature("The hostile undead about make it impossible to rest here.",oPC);
      }

     else
      StandardRest(oPC);
    }*/

   //End of special cases

   /*else if (GetStringLeft(sArea,13)=="ar_pirateisle" && nRnd < 7 && GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_pirate") < 8)
    {
     LaunchAmbush(oPC);
    }*/

   else if (GetStringLeft(sArea,11)=="ar_kozquest" && nRnd < 5)
    {
     LaunchAmbush(oPC);
    }

   else if (sArea=="ar_abyss001" && fHeight < 6.0 && nRnd < 10)
    {
     LaunchAmbush(oPC);
    }

   else if (GetStringRight(sArea,3) != "001" && GetStringLeft(sArea,8)=="ar_abyss" && nRnd < 9)
    {
     LaunchAmbush(oPC);
    }

   else if (GetStringRight(sArea,9)=="ar_behold" && nRnd < 10)
    {
     LaunchAmbush(oPC);
    }

   else if (GetStringLeft(sArea,11)=="ar_warquest" && nRnd < 8)
    {
     LaunchAmbush(oPC);
    }

  else if (GetStringLeft(sArea,11)=="ar_mnkquest" && nRnd < 5)
    {
     LaunchAmbush(oPC);
    }

  else if (GetStringLeft(sArea,11)=="ar_rogquest" && nRnd < 7)
    {
     LaunchAmbush(oPC);
    }

  else if (GetStringLeft(sArea,11)=="ar_clrquest" && nRnd < 7)
    {
     LaunchAmbush(oPC);
    }

  else if (GetStringLeft(sArea,11)=="ar_drdquest" && nRnd < 7)
    {
     LaunchAmbush(oPC);
    }

  else if (GetStringLeft(sArea,11)=="ar_arcquest" && nRnd < 7)
    {
     LaunchAmbush(oPC);
    }

 else if (GetStringLeft(sArea,9)=="ar_dragon" && nRnd < 7)
   {
    LaunchAmbush(oPC);
   }

 else if (GetStringLeft(sArea,8)=="ar_sharp" && nRnd < 5)
   {
    LaunchAmbush(oPC);
   }

 else if (GetStringLeft(sArea,9)=="ar_ambush" && nRnd < 4)
   {
    LaunchAmbush(oPC);
   }

 else if (GetStringLeft(sArea,13)=="ar_darkcavern" && nRnd < 7)
   {
    LaunchAmbush(oPC);
   }

 else if (GetStringLeft(sArea,11)=="ar_slimelab" && GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_narcneen") < 2 && nRnd < 7)
   {
    LaunchAmbush(oPC);
   }

 else if (GetStringLeft(sArea,11)=="ar_merccamp" && nRnd < 8)
   {
    LaunchAmbush(oPC);
   }

 else if (sArea=="ar_sunkhome001" && nRnd < 4)
   {
    LaunchAmbush(oPC);
   }

 else if (GetStringLeft(sArea,7)=="ar_wild" && nRnd < 4)
   {
    LaunchAmbush(oPC);
   }

 else if (GetStringLeft(sArea,10)=="ar_vehlarr" && nRnd < 7)
   {
    LaunchAmbush(oPC);
   }

   //Default Rest
 else
    {
     StandardRest(oPC);
    }
  }
}
