#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();
 object oImpA=GetObjectByTag("zatimp101");
 object oImpB=GetObjectByTag("zatimp102");
 object oHH=GetObjectByTag("zathh101");

 SetPlotFlag(OBJECT_SELF,FALSE);
 SetIsTemporaryEnemy(oPC);
 DetermineCombatRound();
 SetIsTemporaryEnemy(oPC,oImpA);
 AssignCommand(oImpA,DetermineCombatRound());
 SetIsTemporaryEnemy(oPC,oImpB);
 AssignCommand(oImpB,DetermineCombatRound());
 SetIsTemporaryEnemy(oPC,oHH);
 AssignCommand(oHH,DetermineCombatRound());
}
