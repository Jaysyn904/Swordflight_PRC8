#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();
 object oWand=GetItemPossessedBy(OBJECT_SELF,"lichkillwand001");
 object oScroll=GetItemPossessedBy(OBJECT_SELF,"X1_IT_SPDVSCR802");
 int nCount=GetLocalInt(OBJECT_SELF,"PCTALK");
 object oTrigger=GetObjectByTag("tg_mazspeak001");
 int nCombat=GetLocalInt(OBJECT_SELF,"COMBAT");

 if (nCombat==TRUE)
  {
   SetLocalString(oTrigger,"MYSPEAKER","X");
   SetDroppableFlag(oWand,TRUE);
   SetDroppableFlag(oScroll,TRUE);
   SetIsDestroyable(TRUE,FALSE,TRUE);
   SetPlotFlag(OBJECT_SELF,FALSE);
   SetImmortal(OBJECT_SELF,FALSE);
   SetIsTemporaryEnemy(oPC);
   DetermineCombatRound();
  }
}
