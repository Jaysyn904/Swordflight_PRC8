#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetFirstPC();
 object oRatA=GetObjectByTag("candlerat101");
 object oRatB=GetObjectByTag("candlerat102");
 object oRatC=GetObjectByTag("candlerat103");
 object oRatD=GetObjectByTag("candlerat104");
 object oRatE=GetObjectByTag("candlerat105");

 SetIsTemporaryEnemy(oPC,oRatA);
 SetIsTemporaryEnemy(oPC,oRatB);
 SetIsTemporaryEnemy(oPC,oRatC);
 SetIsTemporaryEnemy(oPC,oRatD);
 SetIsTemporaryEnemy(oPC,oRatE);
 AssignCommand(oRatA,DetermineCombatRound());
 AssignCommand(oRatA,DetermineCombatRound());
 AssignCommand(oRatC,DetermineCombatRound());
 AssignCommand(oRatD,DetermineCombatRound());
 AssignCommand(oRatE,DetermineCombatRound());
 SetLocalInt(oRatA,"COMBAT",TRUE);
 SetLocalInt(oRatB,"COMBAT",TRUE);
 SetLocalInt(oRatC,"COMBAT",TRUE);
 SetLocalInt(oRatD,"COMBAT",TRUE);
 SetLocalInt(oRatE,"COMBAT",TRUE);
}
