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

void RemoveWeapons(object oPC, location lLoc, object oDump)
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
}


void main()
{
 object oPC=GetLastPCRested();
 int nLevel=GetHitDice(oPC);
 object oZar=GetObjectByTag("zarala001");
 int nType=GetLastRestEventType();
 int nRest=GetLocalInt(oMod,"RESTYES");
 int nRnd=d10();
 string sArea=GetTag(GetArea(oPC));
 string sAreaID=GetStringRight(sArea,3);
 int nDiff=GetGameDifficulty();
 int nHard=FALSE;
 float fQuest=GetLocalFloat(oMod,"MAINQUEST");
 int nMod=GetLocalInt(oMod,"RAIDLESS");
 int nRSQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_rsinn");
 int nACount=GetLocalInt(GetArea(oPC),"AMBUSHCOUNT");
 int nBRQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_broadfoot");

 if (nACount > 7)
  nACount=7;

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
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("You cannot rest now. Zarala will be irretrievably dead by the time you awake.",oPC);
    }

   else if (GetLocalInt(oPC,"ACTIVEMAGIC")==1)
    {
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("You cannot rest now. Your special magical protections will have worn off by the time you awake.",oPC);
    }

   else if (fQuest > 3.2 && sArea != "ar_final002")
    {
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("It would not do to rest in the middle of an ongoing battle with this dragon.",oPC);
    }

   else if (GetStringLeft(sArea,8)=="ar_wrinn" && nRest==FALSE)
    {
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("You cannot rest anywhere in the inn, only in a room you have purchased.",oPC);
    }

   else if (sArea=="ar_rsinn001")
    {
     if (nRSQuest < 3 && nRest==FALSE)
      {
       AssignCommand(oPC,ClearAllActions());
       FloatingTextStringOnCreature("You cannot rest anywhere in the inn, only in a room you have purchased.",oPC);
      }

     else if (nRSQuest==2)
      {
       object oRack=GetObjectByTag("pl_rsrack001");
       location lDump=GetLocation(oRack);
       object oAnimal=GetAssociate(ASSOCIATE_TYPE_ANIMALCOMPANION,oPC);
       object oFamiliar=GetAssociate(ASSOCIATE_TYPE_FAMILIAR,oPC);

       //StandardRest(oPC);
       ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBlind,oPC,4.0);
       AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_rsinn002")));
       AddJournalQuestEntry("j_rsinn",3,oPC);
       SetPlotFlag(GetObjectByTag("pl_rstree001"),FALSE);
       SetPlotFlag(GetObjectByTag("pl_rstree002"),FALSE);
       SetPlotFlag(GetObjectByTag("pl_rstree003"),FALSE);
       SetLocalInt(GetObjectByTag("pl_rstree001"),"PCTALK",1);
       SetLocalInt(GetObjectByTag("pl_rstree002"),"PCTALK",1);
       SetLocalInt(GetObjectByTag("pl_rstree003"),"PCTALK",1);
       SetMapPinEnabled(GetObjectByTag("wp_dr_gcave012"),1);
       SetEncounterActive(TRUE,GetObjectByTag("enc_werewolf103"));
       DestroyObject(GetObjectByTag("werewolf101"));
       DestroyObject(GetObjectByTag("werewolf102"));
       DestroyObject(GetObjectByTag("werewolf103"));
       SetImmortal(GetObjectByTag("wally101"),FALSE);
       DestroyObject(GetObjectByTag("wally101"));
       RemoveWeapons(oPC,lDump,oRack);
       RemoveWeapons(GetObjectByTag("zarala001"),lDump,oRack);
       PRCForceRest(oPC);
       PRCForceRest(oZar);

       if (GetIsObjectValid(oAnimal))
        PRCForceRest(oAnimal);

       if (GetIsObjectValid(oFamiliar))
        PRCForceRest(oFamiliar);
      }

     else
      {
       StandardRest(oPC);
      }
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

   else if (GetStringLeft(sArea,11)=="ar_hcave002")
    {
     if (GetEncounterActive(GetObjectByTag("enc_orc201")) || GetEncounterActive(GetObjectByTag("enc_orc202"))
         || GetEncounterActive(GetObjectByTag("enc_orc203")) || GetEncounterActive(GetObjectByTag("enc_orc204"))
          || GetEncounterActive(GetObjectByTag("enc_orc205")) || GetEncounterActive(GetObjectByTag("enc_orc206")))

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
    }

   else if (GetStringLeft(sArea,8)=="ar_htomb" && GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_book") < 8)
    {
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("It would be unwise to attempt to rest in this tomb without first making sure it has been cleared of guardians.",oPC);
    }

   else if (GetStringLeft(sArea,8)=="ar_otomb" && GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_book") < 8)
    {
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("It would be unwise to attempt to rest in this tomb without first making sure it has been cleared of guardians.",oPC);
    }

   else if (GetStringLeft(sArea,9)=="ar_dhalle" && GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_book") < 8)
    {
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("It would be unwise to attempt to rest in this ruin without first making sure it has been cleared of guardians.",oPC);
    }

   else if (GetStringLeft(sArea,7)=="ar_glab" && GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_book") < 8)
    {
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("It would be unwise to attempt to rest in this place without first making sure it has been cleared of guardians.",oPC);
    }

   else if (GetStringLeft(sArea,12)=="ar_eastmarch" && GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_book") < 8)
    {
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("It would be unwise to attempt to rest in this place without first making sure it has been cleared of guardians.",oPC);
    }

   else if (GetStringLeft(sArea,7)=="ar_maze" && GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_zorak") < 3)
    {
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("It would be unwise to attempt to rest in this maze while it is still filled with enemies.",oPC);
    }

   //Increase chance that amubush fails to launch if difficulty is easy, or has already occurred in exterior area
   else if (nHard==FALSE && d2()==2)
    {
     StandardRest(oPC);
    }

   else if (!GetIsAreaInterior(GetArea(oPC)) && nACount > 0 && d10() < 8)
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

   //End of special cases

   else if (GetStringLeft(sArea,13)=="ar_pirateisle" && nRnd < 7 && GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_pirate") < 8)
    {
     LaunchAmbush(oPC);
    }

   else if (GetStringLeft(sArea,8)=="ar_zcave" && nRnd < 6)
    {
     LaunchAmbush(oPC);
    }

   else if (GetStringLeft(sArea,8)=="ar_tcave" && nRnd < 5)
    {
     LaunchAmbush(oPC);
    }

   else if (GetStringLeft(sArea,9)=="ar_dhallb" && nRnd < 8 && GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_yuanti") < 7)
    {
     LaunchAmbush(oPC);
    }

   else if (GetStringLeft(sArea,12)=="ar_northroad" && (nRnd+nMod) < 5)
    {
     LaunchAmbush(oPC);
    }

   else if (GetStringLeft(sArea,9)=="ar_nrcave" && nRnd < 7)
    {
     LaunchAmbush(oPC);
    }

   else if (GetStringLeft(sArea,11)=="ar_nrforest" && nRnd < 5)
    {
     LaunchAmbush(oPC);
    }

   else if (GetStringLeft(sArea,11)=="ar_fcave001" && nRnd < 5)
    {
     LaunchAmbush(oPC);
    }

   else if (GetStringLeft(sArea,11)=="ar_eastroad" && (nRnd+nMod) < 5)
    {
     LaunchAmbush(oPC);
    }

   else if (GetStringLeft(sArea,10)=="ar_gobcave" && nRnd < 7)
    {
     LaunchAmbush(oPC);
    }

   else if (GetStringLeft(sArea,9)=="ar_bandit" && nBRQuest < 3 && nRnd < 6)
    {
     LaunchAmbush(oPC);
    }

   else if (GetStringLeft(sArea,9)=="ar_ercave" && nRnd < 7)
    {
     LaunchAmbush(oPC);
    }

   //Default Rest
   else
    {
     StandardRest(oPC);
     /*SetLocalInt(oMod,"AMBUSH",FALSE);

     if (!GetHasFeat(FEAT_KEEN_SENSE,oPC))
      {
       ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSnore,oPC,29.0);
      }

     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBlind,oPC,29.0);*/
    }
  }
}
