//Has NPC attack if conversation is aborted,
//but only if conversation has reached a certain point.

#include "NW_I0_GENERIC"
void main()
{
 if (GetLocalInt(OBJECT_SELF,"PCTALK") >= 1)
  {
   SetIsTemporaryEnemy(GetPCSpeaker());
   DetermineCombatRound();
  }
}
