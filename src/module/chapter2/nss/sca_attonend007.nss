//triggers combat on end of conversation
//removes plog flag if called for

#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();
 object oSelf=OBJECT_SELF;

 SetIsDestroyable(FALSE,FALSE,FALSE);
 SetLocalInt(oSelf,"NORAISE",TRUE);
 SetPlotFlag(oSelf,FALSE);
 SetIsTemporaryEnemy(oPC);
 DetermineCombatRound();
 SetLocalInt(OBJECT_SELF,"COMBAT",TRUE);
}
