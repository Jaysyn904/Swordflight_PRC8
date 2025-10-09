#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();
 object oSharkA=GetObjectByTag("shark101");
 object oSharkB=GetObjectByTag("shark102");
 object oSharkC=GetObjectByTag("shark103");
 object oSharkD=GetObjectByTag("shark104");
 object oSharkE=GetObjectByTag("shark105");

 SetIsTemporaryEnemy(oPC,oSharkA);
 AssignCommand(oSharkA,DetermineCombatRound());
 SetIsTemporaryEnemy(oPC,oSharkB);
 AssignCommand(oSharkB,DetermineCombatRound());
 SetIsTemporaryEnemy(oPC,oSharkC);
 AssignCommand(oSharkC,DetermineCombatRound());
 SetIsTemporaryEnemy(oPC,oSharkD);
 AssignCommand(oSharkD,DetermineCombatRound());
 SetIsTemporaryEnemy(oPC,oSharkE);
 AssignCommand(oSharkE,DetermineCombatRound());
}
