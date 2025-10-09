#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();
 object oBatA=GetObjectByTag("bat101");
 object oBatB=GetObjectByTag("bat102");
 object oBatC=GetObjectByTag("bat103");
 object oBatD=GetObjectByTag("bat104");
 object oBatE=GetObjectByTag("bat105");
 object oBatF=GetObjectByTag("bat106");
 object oBatG=GetObjectByTag("bat107");
 object oBatH=GetObjectByTag("bat108");
 object oBatI=GetObjectByTag("bat109");

 SetIsTemporaryEnemy(oPC,oBatA);
 AssignCommand(oBatA,DetermineCombatRound());
 SetIsTemporaryEnemy(oPC,oBatB);
 AssignCommand(oBatB,DetermineCombatRound());
 SetIsTemporaryEnemy(oPC,oBatC);
 AssignCommand(oBatC,DetermineCombatRound());
 SetIsTemporaryEnemy(oPC,oBatD);
 AssignCommand(oBatD,DetermineCombatRound());
 SetIsTemporaryEnemy(oPC,oBatE);
 AssignCommand(oBatE,DetermineCombatRound());
 SetIsTemporaryEnemy(oPC,oBatF);
 AssignCommand(oBatF,DetermineCombatRound());
 SetIsTemporaryEnemy(oPC,oBatG);
 AssignCommand(oBatG,DetermineCombatRound());
 SetIsTemporaryEnemy(oPC,oBatH);
 AssignCommand(oBatH,DetermineCombatRound());
 SetIsTemporaryEnemy(oPC,oBatI);
 AssignCommand(oBatI,DetermineCombatRound());
}
