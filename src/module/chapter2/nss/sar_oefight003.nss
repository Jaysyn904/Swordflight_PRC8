#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetEnteringObject();
 int nFight=GetLocalInt(OBJECT_SELF,"FIGHTSTART");
 object oFoeA=GetObjectByTag("archon101");
 object oFoeB=GetObjectByTag("archon102");
 object oFoeC=GetObjectByTag("archon103");
 object oFoeD=GetObjectByTag("archon104");
 object oFoeE=GetObjectByTag("archon105");
 object oFoeF=GetObjectByTag("archon106");
 object oFoeG=GetObjectByTag("archon107");
 object oFoeH=GetObjectByTag("archon108");

 if (!GetIsPC(oPC))
  return;

 if (nFight==TRUE)
  {
   if (GetIsObjectValid(oFoeA) && !GetIsDead(oFoeA))
    {
     SetIsTemporaryEnemy(oPC,oFoeA);
     AssignCommand(oFoeA,DetermineCombatRound());
    }

   if (GetIsObjectValid(oFoeB) && !GetIsDead(oFoeB))
    {
     SetIsTemporaryEnemy(oPC,oFoeB);
     AssignCommand(oFoeB,DetermineCombatRound());
    }

   if (GetIsObjectValid(oFoeC) && !GetIsDead(oFoeC))
    {
     SetIsTemporaryEnemy(oPC,oFoeC);
     AssignCommand(oFoeC,DetermineCombatRound());
    }

   if (GetIsObjectValid(oFoeD) && !GetIsDead(oFoeD))
    {
     SetIsTemporaryEnemy(oPC,oFoeD);
     AssignCommand(oFoeD,DetermineCombatRound());
    }

   if (GetIsObjectValid(oFoeE) && !GetIsDead(oFoeE))
    {
     SetIsTemporaryEnemy(oPC,oFoeE);
     AssignCommand(oFoeE,DetermineCombatRound());
    }

   if (GetIsObjectValid(oFoeF) && !GetIsDead(oFoeF))
    {
     SetIsTemporaryEnemy(oPC,oFoeF);
     AssignCommand(oFoeF,DetermineCombatRound());
    }

   if (GetIsObjectValid(oFoeG) && !GetIsDead(oFoeG))
    {
     SetIsTemporaryEnemy(oPC,oFoeG);
     AssignCommand(oFoeG,DetermineCombatRound());
    }

   if (GetIsObjectValid(oFoeH) && !GetIsDead(oFoeH))
    {
     SetIsTemporaryEnemy(oPC,oFoeH);
     AssignCommand(oFoeH,DetermineCombatRound());
    }
  }
}
