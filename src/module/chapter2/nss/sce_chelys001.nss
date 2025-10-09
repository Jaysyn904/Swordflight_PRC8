#include "NW_I0_GENERIC"

void main()
{
 object oSelf=OBJECT_SELF;
 object oPC=GetPCSpeaker();
 object oKel=GetNearestObjectByTag("ishadin001");

 if (GetLocalInt(oSelf,"PCTALK") < 1)
  {
   SetLocalInt(oKel,"PCTALK",1);
   SetIsDestroyable(FALSE,FALSE,FALSE);
   SetLocalInt(oSelf,"NORAISE",TRUE);
   SetPlotFlag(oSelf,FALSE);
   SetImmortal(oSelf,FALSE);
   SpeakString("Guess you don't want to listen to my proposal.");
   SetIsTemporaryEnemy(oPC);
   DetermineCombatRound();
  }
}
