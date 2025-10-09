//triggers combat on end of conversation
//removes plot flag if called for

#include "NW_I0_GENERIC"

void main()
{
 SetPlotFlag(OBJECT_SELF,FALSE);
 SetIsTemporaryEnemy(GetPCSpeaker());
 DetermineCombatRound();
}

