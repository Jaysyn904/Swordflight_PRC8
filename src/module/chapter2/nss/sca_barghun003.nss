#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();
 object oDez=GetObjectByTag("dez001");
 object oInar=GetObjectByTag("inarad001");
 object oReth=GetObjectByTag("rethan001");

 SetPlotFlag(oDez,FALSE);
 SetPlotFlag(oInar,FALSE);
 SetPlotFlag(oReth,FALSE);
 SetIsTemporaryEnemy(oPC,oDez);
 SetIsTemporaryEnemy(oPC,oInar);
 SetIsTemporaryEnemy(oPC,oReth);
 AssignCommand(oDez,DetermineCombatRound());
 AssignCommand(oInar,DetermineCombatRound());
 AssignCommand(oReth,DetermineCombatRound());
}
