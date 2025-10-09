//triggers combat on end of conversation
//removes plog flag if called for

#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");
 object oTomb=GetObjectByTag("pl_revtomb001");

 if (nTalk==2)
  {
   ActionMoveToObject(oTomb);
   DestroyObject(OBJECT_SELF,6.0);
  }

 else if (nTalk==3)
  {
   SetIsTemporaryEnemy(oPC);
   DetermineCombatRound();
  }
}
