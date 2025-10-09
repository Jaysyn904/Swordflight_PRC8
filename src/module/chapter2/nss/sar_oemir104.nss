#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetEnteringObject();
 object oBaseArea=GetObjectByTag("mirforest001");
 object oSelf=OBJECT_SELF;
 int nWeather=GetWeather(oBaseArea);
 object oFeyA=GetObjectByTag("mirsatyr101");
 object oFeyB=GetObjectByTag("mirsatyr102");
 object oFeyC=GetObjectByTag("mirsatyr103");
 object oFeyD=GetObjectByTag("mirsatyr104");
 object oFeyE=GetObjectByTag("mirsatyr105");
 object oFeyF=GetObjectByTag("mirsatyr106");
 object oFeyG=GetObjectByTag("mirnymph101");
 object oFeyH=GetObjectByTag("mirnymph102");
 int nFight=GetLocalInt(oSelf,"FIGHTSTART");

 if (!GetIsPC(oPC))
  return;

 if (nWeather==WEATHER_RAIN)
  {
   SetWeather(oSelf,WEATHER_RAIN);
  }

 else
  {
   SetWeather(oSelf,WEATHER_CLEAR);
  }

 if (nFight==TRUE)
  {
   if (GetIsObjectValid(oFeyA) && !GetIsDead(oFeyA))
    {
     SetIsTemporaryEnemy(oPC,oFeyA);
     AssignCommand(oFeyA,DetermineCombatRound());
    }

   if (GetIsObjectValid(oFeyB) && !GetIsDead(oFeyB))
    {
     SetIsTemporaryEnemy(oPC,oFeyB);
     AssignCommand(oFeyB,DetermineCombatRound());
    }

   if (GetIsObjectValid(oFeyC) && !GetIsDead(oFeyC))
    {
     SetIsTemporaryEnemy(oPC,oFeyC);
     AssignCommand(oFeyC,DetermineCombatRound());
    }

   if (GetIsObjectValid(oFeyD) && !GetIsDead(oFeyD))
    {
     SetIsTemporaryEnemy(oPC,oFeyD);
     AssignCommand(oFeyD,DetermineCombatRound());
    }

   if (GetIsObjectValid(oFeyE) && !GetIsDead(oFeyE))
    {
     SetIsTemporaryEnemy(oPC,oFeyE);
     AssignCommand(oFeyE,DetermineCombatRound());
    }

   if (GetIsObjectValid(oFeyF) && !GetIsDead(oFeyF))
    {
     SetIsTemporaryEnemy(oPC,oFeyF);
     AssignCommand(oFeyF,DetermineCombatRound());
    }

   if (GetIsObjectValid(oFeyG) && !GetIsDead(oFeyG))
    {
     SetIsTemporaryEnemy(oPC,oFeyG);
     AssignCommand(oFeyG,DetermineCombatRound());
    }

   if (GetIsObjectValid(oFeyH) && !GetIsDead(oFeyH))
    {
     SetIsTemporaryEnemy(oPC,oFeyH);
     AssignCommand(oFeyH,DetermineCombatRound());
    }
  }
}
