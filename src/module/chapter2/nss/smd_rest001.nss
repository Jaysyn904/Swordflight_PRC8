//OnRest Script for the module.
//For Reference:
//REST_EVENTTYPE_REST_CANCELLED
//REST_EVENTTYPE_REST_FINISHED
//REST_EVENTTYPE_REST_INVALID
//REST_EVENTTYPE_REST_STARTED

#include "nw_i0_generic"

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

  if(!GetHasFeat(FEAT_KEEN_SENSE,oVictim))
   {
    ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSnore,oVictim,2.5);
   }

  ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBlind,oVictim,2.5);
  DelayCommand(2.3,AssignCommand(oVictim,ClearAllActions()));
  DelayCommand(2.4,SetTime(GetTimeHour()+1,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond()));
  DelayCommand(2.5,ExecuteScript("s_ambush001",OBJECT_SELF));
 }

//Has Zarala change clothes every time the PC rests
void ChangeClothes(object oChanger)
 {
  int nClothesCount=GetLocalInt(oChanger,"CLOTHESCOUNT")+1;
  object oOutfitA=GetItemPossessedBy(oChanger,"NW_CLOTH002");  //1)Performer's Outfit
  object oOutfitB=GetItemPossessedBy(oChanger,"NW_CLOTH012");  //2)Conjurer's Robe
  object oOutfitC=GetItemPossessedBy(oChanger,"NW_CLOTH003");  //3)Noble's Outfit
  object oOutfitD=GetItemPossessedBy(oChanger,"NW_CLOTH020");  //4)Illusionist's Robe
  object oOutfitE=GetItemPossessedBy(oChanger,"NW_CLOTH010");  //5)Paladin's Outfit
  object oOutfitF=GetItemPossessedBy(oChanger,"NW_CLOTH026");  //6)Necromancer's Robe
  object oOutfitG=GetItemPossessedBy(oChanger,"NW_CLOTH004");  //7)Rogue's Tunic
  object oOutfitH=GetItemPossessedBy(oChanger,"NW_CLOTH008");  //8)Sorcerer's Robe
  object oOutfitI=GetItemPossessedBy(oChanger,"NW_CLOTH025");  //9)Warrior's Tunic
  object oOutfitJ=GetItemPossessedBy(oChanger,"x2_it_pmrobe"); //10)Palemaster's Robe
  object oOutfitK=GetItemPossessedBy(oChanger,"NW_CLOTH028");  //11)Noble's Tunic
  object oOutfitL=GetItemPossessedBy(oChanger,"NW_CLOTH005");  //12)Wizard's Robe
  object oOutfitM=GetItemPossessedBy(oChanger,"NW_MCLOTH006"); //13)Robe of Light

  if(GetIsObjectValid(oOutfitA) && nClothesCount==1)
   {
    AssignCommand(oChanger,ActionEquipItem(oOutfitA,INVENTORY_SLOT_CHEST));
    SetLocalInt(oChanger,"CLOTHESCOUNT",nClothesCount);
   }

  else if(GetIsObjectValid(oOutfitB) && nClothesCount==2)
   {
    AssignCommand(oChanger,ActionEquipItem(oOutfitB,INVENTORY_SLOT_CHEST));
    SetLocalInt(oChanger,"CLOTHESCOUNT",nClothesCount);
   }

  else if(GetIsObjectValid(oOutfitC) && nClothesCount==3)
   {
    AssignCommand(oChanger,ActionEquipItem(oOutfitC,INVENTORY_SLOT_CHEST));
    SetLocalInt(oChanger,"CLOTHESCOUNT",nClothesCount);
   }

  else if(GetIsObjectValid(oOutfitD) && nClothesCount==4)
   {
    AssignCommand(oChanger,ActionEquipItem(oOutfitD,INVENTORY_SLOT_CHEST));
    SetLocalInt(oChanger,"CLOTHESCOUNT",nClothesCount);
   }

  else if(GetIsObjectValid(oOutfitE) && nClothesCount==5)
   {
    AssignCommand(oChanger,ActionEquipItem(oOutfitE,INVENTORY_SLOT_CHEST));
    SetLocalInt(oChanger,"CLOTHESCOUNT",nClothesCount);
   }

  else if(GetIsObjectValid(oOutfitF) && nClothesCount==6)
   {
    AssignCommand(oChanger,ActionEquipItem(oOutfitF,INVENTORY_SLOT_CHEST));
    SetLocalInt(oChanger,"CLOTHESCOUNT",nClothesCount);
   }

  else if(GetIsObjectValid(oOutfitG) && nClothesCount==7)
   {
    AssignCommand(oChanger,ActionEquipItem(oOutfitG,INVENTORY_SLOT_CHEST));
    SetLocalInt(oChanger,"CLOTHESCOUNT",nClothesCount);
   }

  else if(GetIsObjectValid(oOutfitH) && nClothesCount==8)
   {
    AssignCommand(oChanger,ActionEquipItem(oOutfitH,INVENTORY_SLOT_CHEST));
    SetLocalInt(oChanger,"CLOTHESCOUNT",nClothesCount);
   }

  else if(GetIsObjectValid(oOutfitI) && nClothesCount==9)
   {
    AssignCommand(oChanger,ActionEquipItem(oOutfitI,INVENTORY_SLOT_CHEST));
    SetLocalInt(oChanger,"CLOTHESCOUNT",nClothesCount);
   }

  else if(GetIsObjectValid(oOutfitJ) && nClothesCount==10)
   {
    AssignCommand(oChanger,ActionEquipItem(oOutfitJ,INVENTORY_SLOT_CHEST));
    SetLocalInt(oChanger,"CLOTHESCOUNT",nClothesCount);
   }

  else if(GetIsObjectValid(oOutfitK) && nClothesCount==11)
   {
    AssignCommand(oChanger,ActionEquipItem(oOutfitK,INVENTORY_SLOT_CHEST));
    SetLocalInt(oChanger,"CLOTHESCOUNT",nClothesCount);
   }

  else if(GetIsObjectValid(oOutfitL) && nClothesCount==12)
   {
    AssignCommand(oChanger,ActionEquipItem(oOutfitL,INVENTORY_SLOT_CHEST));
    SetLocalInt(oChanger,"CLOTHESCOUNT",nClothesCount);
   }

  else if (GetIsObjectValid(oOutfitM) && nClothesCount==13)
   {
    AssignCommand(oChanger,ActionEquipItem(oOutfitM,INVENTORY_SLOT_CHEST));
    SetLocalInt(oChanger,"CLOTHESCOUNT",0);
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
 int nQuest=GetLocalInt(oMod,"MAINQUEST");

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
    FloatingTextStringOnCreature("You spend some hours in the reverie of the elves, and feel much refreshed as a result.",oPC);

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

   else if (GetStringLeft(sArea,9)=="galestate" && nRest==FALSE)
    {
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("This section of the estate is not a suitable place to rest. You should return to your quarters.",oPC);
    }

   else if (sArea=="sewerhideout003" && GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_tguild") < 4)
    {
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("Only members of the guild may rest here.",oPC);
    }

   else if (GetStringLeft(sArea,9)=="krakeninn" && nRest==FALSE)
    {
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("You can only rest here within a room you have rented.",oPC);
    }

   else if (GetStringLeft(sArea,5)=="ddinn" && nRest==FALSE)
    {
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("You can only rest here within a room you have rented.",oPC);
    }

   else if (sArea=="xdarkclmprt202" && GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_bborcA") < 6)
    {
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("It would not be wise to rest so close to a town full of hostile orcs.",oPC);
    }

   else if (sArea=="xdarkclmprt203" && GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_bborcA") < 4)
    {
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("It would not be wise to rest here while the cult is still active.",oPC);
    }

   else if (sArea=="xdarkclmprt204" && GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_bborcA") < 4)
    {
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("It would not be wise to rest here while the cult is still active.",oPC);
    }

   else if (sArea=="xdarkclmprt401" && nRest==FALSE)
    {
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("This part of the dungeon is not a safe or suitable place to rest.",oPC);
    }

   else if (sArea=="mirforest001")
    {
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("A burning village strewn with corpses, on the edge of a goblin-infested forest, is neither a safe nor pleasant place to rest. You would do better to try resting within one of the buildings about.",oPC);
    }

   else if (sArea=="tebnas001" && GetLocalInt(oMod,"GOBLINQUEST") < 1)
    {
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("You should make sure all goblins in the village have been dealt with before resting.",oPC);
    }

   else if (GetStringLeft(sArea,7)=="zaglair" && GetLocalInt(oMod,"ZAGQUEST") < 1)
    {
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("You should not try to rest in this place before clearing it of foes.",oPC);
    }

   else if (sArea=="ambushzone007" && GetLocalInt(oMod,"WILDQUEST") < 2)
    {
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("It would not be wise to rest here while the raiders are still at large.",oPC);
    }

   else if (GetStringLeft(sArea,9)=="wildtrail" && GetLocalInt(oMod,"WILDQUEST") < 2)
    {
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("It would not be wise to rest here while the raiders are still at large.",oPC);
    }

   else if (GetStringLeft(sArea,10)=="xorcmtn002" && GetLocalInt(oMod,"MMORCQUEST") < 3)
    {
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("So long as the orcs are active here, it would be best to try resting a bit further away from the center of their main force.",oPC);
    }

   else if (sArea=="xdarkclmprt702" && nRest==FALSE)
    {
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("It would be best to rest within the kobold encampment.",oPC);
    }

   else if (sArea=="xcalimdesert001" && nRest==FALSE)
    {
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("It would be best to rest within the encampment.",oPC);
    }

   else if (sArea=="ratcenter001" && GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_wererat") < 3)
    {
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("You dare not rest in this place until at least some of the forces occupying it have been cleared out.",oPC);
    }

   //Increase chance that amubush fails to launch if difficulty is easy.
   else if (nHard==FALSE && d2()==2)
    {
     SetLocalInt(oMod,"AMBUSH",FALSE);

     if(!GetHasFeat(FEAT_KEEN_SENSE,oPC))
      {
       ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSnore,oPC,29.0);
      }

     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBlind,oPC,29.0);

     if (nQuest < 4)
      ChangeClothes(GetObjectByTag("zarala002"));

     if (GetLocalInt(GetObjectByTag("zarala002"),"PCTALK")==6)
      SetLocalInt(GetObjectByTag("zarala002"),"PCTALK",7);
    }

   //Chance of Ambush in these areas:
   else if (sArea=="xdarkclmprt101" && GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_sewergold") < 4 && nRnd < 8)
    {
     LaunchAmbush(oPC);
    }

   else if (sArea=="xdarkclmprt102" && GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_sewergold") < 4 && nRnd < 8)
    {
     LaunchAmbush(oPC);
    }

   else if (sArea=="xdarkclmprt103" && GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_sewergold") < 4 && nRnd < 8)
    {
     LaunchAmbush(oPC);
    }

   else if (sArea=="xdarkclmprt501" && nRnd <=8)
    {
     LaunchAmbush(oPC);
    }

   else if (sArea=="xdarkclmprt503" && nRnd <=7)
    {
     LaunchAmbush(oPC);
    }

   else if (GetStringLeft(sArea,10)=="darkclmprt" && nRnd <= 5)
    {
     LaunchAmbush(oPC);
    }

   else if (sArea=="ambushzone006" && nRnd <=3)
    {
     LaunchAmbush(oPC);
    }

   else if (sArea=="ambushzone008" && nRnd <=3)
    {
     LaunchAmbush(oPC);
    }

   else if (GetStringLeft(sArea,9)=="mirforest" && nRnd <=5)
    {
     LaunchAmbush(oPC);
    }

   else if (GetStringLeft(sArea,6)=="orcmtn" && nRnd <=5)
    {
     LaunchAmbush(oPC);
    }

   else if (GetStringLeft(sArea,13)=="desertdungeon" && nRnd <=8)
    {
     LaunchAmbush(oPC);
    }

   else if (GetStringLeft(sArea,11)=="calimdesert" && nRnd <=5)
    {
     LaunchAmbush(oPC);
    }

   else if (GetStringLeft(sArea,11)=="spiderswamp" && nRnd <=7)
    {
     LaunchAmbush(oPC);
    }

   else if (sArea=="ratcenter001" && nRnd <=4)
    {
     LaunchAmbush(oPC);
    }

   //Default Rest
   else
    {
     SetLocalInt(oMod,"AMBUSH",FALSE);

     if (!GetHasFeat(FEAT_KEEN_SENSE,oPC))
      {
       ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSnore,oPC,29.0);
      }

     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBlind,oPC,29.0);

     if (nQuest < 4)
      ChangeClothes(GetObjectByTag("zarala002"));

     if (GetLocalInt(GetObjectByTag("zarala002"),"PCTALK")==6)
      SetLocalInt(GetObjectByTag("zarala002"),"PCTALK",7);
    }
  }
}
