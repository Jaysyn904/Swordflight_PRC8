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
  ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSnore,oVictim,2.5);
  ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBlind,oVictim,2.5);
  DelayCommand(2.3,AssignCommand(oVictim,ClearAllActions()));
  DelayCommand(2.4,SetTime(GetTimeHour()+1,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond()));
  DelayCommand(2.5,ExecuteScript("s_ambush_001",OBJECT_SELF));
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

 int nBandit=GetLocalInt(oMod,"BANDITDEFEAT");
 int nAsabi=GetLocalInt(oMod,"ASABIDEFEAT");

 if (nDiff==GAME_DIFFICULTY_CORE_RULES || nDiff==GAME_DIFFICULTY_DIFFICULT
     || nDiff==GAME_DIFFICULTY_NORMAL)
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
   FloatingTextStringOnCreature("You wake refreshed, having slept peacefully for 8 hours.",oPC);
  }

 if (nType == REST_EVENTTYPE_REST_STARTED)
  {
   if (GetIsDead(oZar) || GetHasEffect(EFFECT_TYPE_PETRIFY,oZar))
    {
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("You cannot rest now. Zarala will be irretrievably dead by the time you awake.",oPC);
    }

   else if (sArea=="ShiftingSands001" && nRest==FALSE)
    {
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("It is hard to sleep in a noisy tavern. Perhaps you should get a room.",oPC);
    }

   /*else if (sArea=="ShiftingSands002")
    {
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("This is not a suitable place to rest.",oPC);
    }*/

   else if (sArea=="ShiftingSands003" && nRest==FALSE)
    {
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("If you do not sleep in your own room, another guest is likely to step on you.",oPC);
    }

   else if (nHard==FALSE && d2()==2)
    {
     SetLocalInt(oMod,"AMBUSH",FALSE);
     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSnore,oPC,29.0);
     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBlind,oPC,29.0);
    }

   else if (sArea=="caravan001" && nRnd <=4)
    {
     LaunchAmbush(oPC);
    }

   else if (sArea=="desertpath001" && nRnd <=3)
    {
     LaunchAmbush(oPC);
    }

   else if (sArea=="desertroute001" && nRnd <=5)
    {
     LaunchAmbush(oPC);
    }

   else if (sArea=="bandit001" && nRnd <=5)
    {
     LaunchAmbush(oPC);
    }

   else if (sArea=="bandit002" && nBandit < 30 && nRnd <=6 && nLevel < 4)
    {
     LaunchAmbush(oPC);
    }

   else if (sArea=="bandit003" && nBandit < 30 && nRnd <=9 && nLevel < 4)
    {
     LaunchAmbush(oPC);
    }

   else if (sArea=="bandit004" && nBandit < 30 && nRnd <=9 && nLevel < 4)
    {
     LaunchAmbush(oPC);
    }

   else if (sArea=="spidercave001" && nRnd <=8)
    {
     LaunchAmbush(oPC);
    }

   else if (sArea=="desertruin"+sAreaID && nRnd <=7)
    {
     LaunchAmbush(oPC);
    }

   else if (sArea=="fardesert001" && nRnd <=6 && nAsabi < 30)
    {
     LaunchAmbush(oPC);
    }

   /*else if (sArea=="asabicave001")  //&& nRnd <=9 && nAsabi < 30)
    {
     //LaunchAmbush(oPC);
     AssignCommand(oPC,ClearAllActions());
     FloatingTextStringOnCreature("This is not a suitable place to rest.",oPC);
    }*/

   else
    {
     SetLocalInt(oMod,"AMBUSH",FALSE);
     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSnore,oPC,29.0);
     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBlind,oPC,29.0);
    }
  }
}
