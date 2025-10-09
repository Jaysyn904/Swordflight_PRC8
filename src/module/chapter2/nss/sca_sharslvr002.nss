#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();

 SetPlotFlag(OBJECT_SELF,FALSE);
 SetIsTemporaryEnemy(oPC);
 DetermineCombatRound();
 AddJournalQuestEntry("j_sharslave",1,oPC);
}

