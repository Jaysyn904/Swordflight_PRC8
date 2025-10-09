#include "nw_i0_generic"

void main()
{
 object oPC=GetFirstPC();
 object oTrig=GetObjectByTag("tg_vampirehlf001");
 object oHlfB=GetObjectByTag("vampirehlf202");
 object oHlfC=GetObjectByTag("vampirehlf203");

 DeleteLocalString(oTrig,"MYSPEAKER");
 SetPlotFlag(OBJECT_SELF,FALSE);
 SetIsTemporaryEnemy(oPC,OBJECT_SELF);
 DetermineCombatRound();
 SetIsTemporaryEnemy(oPC,oHlfB);
 AssignCommand(oHlfB,DetermineCombatRound());
 SetPlotFlag(oHlfC,FALSE);
 SetIsTemporaryEnemy(oPC,oHlfC);
 AssignCommand(oHlfC,DetermineCombatRound());
 AddJournalQuestEntry("j_vmprhlf",1,oPC);
 SetLocalInt(OBJECT_SELF,"COMBAT",TRUE);
}
