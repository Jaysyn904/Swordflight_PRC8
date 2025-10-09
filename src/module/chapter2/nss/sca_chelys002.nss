#include "NW_I0_GENERIC"

void main()
{
 object oSelf=OBJECT_SELF;
 object oPC=GetPCSpeaker();
 object oKel=GetNearestObjectByTag("ishadin001");
 object oTrig=GetNearestObjectByTag("tg_chelspeak001");

 DestroyObject(oTrig);
 SetLocalInt(oKel,"PCTALK",1);
 SetIsDestroyable(FALSE,FALSE,FALSE);
 SetLocalInt(oSelf,"NORAISE",TRUE);
 SetPlotFlag(oSelf,FALSE);
 SetImmortal(oSelf,FALSE);
 SetIsTemporaryEnemy(oPC);
 DetermineCombatRound();
}
