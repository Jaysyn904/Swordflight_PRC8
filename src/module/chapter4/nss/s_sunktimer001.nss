#include "prc_inc_racial"

void main()
{
 //object oPC=GetFirstPC();
 //object oArea=GetObjectByTag("ar_aboleth006");
 object oPC=OBJECT_SELF;
 int nCount=GetLocalInt(oPC,"TIMECOUNT");
 int nUW=GetLocalInt(oPC,"UNDERWATER");
 int nMod=GetAbilityModifier(ABILITY_CONSTITUTION,oPC);
 int nRace=MyPRCGetRacialType(oPC);
 effect eHit=EffectDamage(d10(3)+10,DAMAGE_TYPE_POSITIVE);
 int nLimit=9+(nMod*2); //12+(nMod*2)
 int nTime=nLimit-nCount;
 int nRnd=Random(3)+1;
 string sName;

 if (GetIsPC(oPC))
  sName="You have";

 else
  sName=GetName(oPC)+" has";

 if (nUW==FALSE)
  return;

 if (nRace==RACIAL_TYPE_CONSTRUCT || nRace==RACIAL_TYPE_ELEMENTAL || nRace==RACIAL_TYPE_UNDEAD)
  {
   DelayCommand(10.0,ExecuteScript("s_sunktimer001",oPC));

   if (nRnd==3 && GetIsPC(oPC))
    SendMessageToPC(oPC,"As you do not need to breathe in your current form, the passage of time beneath the water does not affect you.");
  }

 else if (nCount < nLimit)
  {
   SetLocalInt(oPC,"TIMECOUNT",nCount+1);
   DelayCommand(10.0,ExecuteScript("s_sunktimer001",oPC));

   if (nTime==12)
    FloatingTextStringOnCreature(sName+" breath for 2 more minutes.",oPC);

   else if (nTime==9)
    FloatingTextStringOnCreature(sName+" breath for about 1 minute and 30 seconds.",oPC);

   else if (nTime==6)
    FloatingTextStringOnCreature(sName+" breath for 1 more minute.",oPC);

   else if (nTime==3)
     FloatingTextStringOnCreature(sName+" breath for only 30 more seconds.",oPC);

   else if (nTime==1)
     FloatingTextStringOnCreature(sName+" breath for only 10 more seconds!",oPC);

   else if (nRnd==3 && GetIsPC(oPC))
    SendMessageToPC(oPC,"Holding your breath, you make your way through the water.");
  }

 else
  {
   SetLocalInt(oPC,"TIMECOUNT",nCount+1);
   FloatingTextStringOnCreature(sName+" begun to drown, and must get above water quickly",oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
   DelayCommand(3.0,ExecuteScript("s_sunktimer001",oPC));
  }
}
