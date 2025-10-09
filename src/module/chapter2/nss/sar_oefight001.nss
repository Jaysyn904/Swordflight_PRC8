#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetEnteringObject();
 object oThugA=GetObjectByTag("thugA101");
 object oThugB=GetObjectByTag("thugA102");
 object oThugC=GetObjectByTag("thugA103");
 object oThugD=GetObjectByTag("thugA104");
 object oThugE=GetObjectByTag("thugA105");
 int nFight=GetLocalInt(OBJECT_SELF,"FIGHTSTART");

 if (!GetIsPC(oPC))
  return;

 if (nFight==TRUE)
  {
   if (GetIsObjectValid(oThugA) && !GetIsDead(oThugA))
    {
     SetIsTemporaryEnemy(oPC,oThugA);
     AssignCommand(oThugA,DetermineCombatRound());
    }

   if (GetIsObjectValid(oThugB) && !GetIsDead(oThugB))
    {
     SetIsTemporaryEnemy(oPC,oThugB);
     AssignCommand(oThugB,DetermineCombatRound());
    }

   if (GetIsObjectValid(oThugC) && !GetIsDead(oThugC))
    {
     SetIsTemporaryEnemy(oPC,oThugC);
     AssignCommand(oThugC,DetermineCombatRound());
    }

   if (GetIsObjectValid(oThugD) && !GetIsDead(oThugD))
    {
     SetIsTemporaryEnemy(oPC,oThugD);
     AssignCommand(oThugD,DetermineCombatRound());
    }

   if (GetIsObjectValid(oThugE) && !GetIsDead(oThugE))
    {
     SetIsTemporaryEnemy(oPC,oThugE);
     AssignCommand(oThugE,DetermineCombatRound());
    }
  }
}
