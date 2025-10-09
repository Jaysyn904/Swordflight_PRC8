#include "nw_i0_generic"

void main()
{
 object oPC=GetFirstPC();
 object oMove=GetNearestObjectByTag("wp_final002");
 object oZar=GetObjectByTag("zarala001");

 AddJournalQuestEntry("j_book",11,oPC);
 SetIsTemporaryEnemy(oPC);
 DetermineCombatRound();
 SetLocalInt(OBJECT_SELF,"COMBAT",TRUE);
 AssignCommand(oZar,ClearAllActions());
 AssignCommand(oZar,ActionMoveToObject(oMove,TRUE));
}
