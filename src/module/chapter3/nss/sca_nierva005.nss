//Fire henchman
#include "x0_i0_henchman"

void main()
{
 object oPC=GetPCSpeaker();
 int nScale=GetModuleXPScale()-2;
 string sTag=GetTag(OBJECT_SELF);
 object oMod=GetModule();
 object oNierva=GetObjectByTag("nierva001");
 int nXP=GetJournalQuestExperience("j_dark");

 AssignCommand(oNierva,ClearAllActions());
 FireHenchman(oPC,oNierva);
 SetPlotFlag(oNierva,TRUE);
 SetModuleXPScale(nScale);
 SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchman");
 SetLocalInt(OBJECT_SELF,"PCTALK",5);
 GiveXPToCreature(oPC,nXP);
}
