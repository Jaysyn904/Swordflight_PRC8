//Fire henchman
#include "x0_i0_henchman"

void main()
{
 object oPC=GetPCSpeaker();
 int nScale=GetModuleXPScale()-2;
 object oMod=GetModule();
 int nXP=GetJournalQuestExperience("j_ogredungeon");

 SetLocalInt(OBJECT_SELF,"X2_HENCH_STEALTH_MODE",0);
 ClearAllActions();
 FireHenchman(oPC);
 SetPlotFlag(OBJECT_SELF,TRUE);

 SetModuleXPScale(nScale);
 SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchman");
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
 AddJournalQuestEntry("j_ogredungeon",7,oPC);
}
