#include "prc_inc_util"
void main()
{
 object oPC=GetPCSpeaker();
 int nLevel=GetHitDice(oPC);
 int nXP=GetJournalQuestExperience("j_calimreturn");
 int nReward=(nXP/3)+(10000/nLevel);

 SendMessageToPC(oPC,"You have learned more of the developing situation back in Calimshan.");
 GiveXPToCreature(oPC,nReward);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
