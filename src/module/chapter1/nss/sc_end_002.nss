#include "NW_I0_GENERIC"

void main()
{
 if (GetLocalInt(OBJECT_SELF,"PCTALK") < 1)
  {
   SetPlotFlag(OBJECT_SELF,FALSE);
   SetIsTemporaryEnemy(GetPCSpeaker());
   DetermineCombatRound();
  }
}
