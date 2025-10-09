//Fire henchman
#include "x0_i0_henchman"

void main()
{
 object oPC=GetPCSpeaker();
 int nScale=GetModuleXPScale()-2;
 object oMod=GetModule();
 object oJalk=GetObjectByTag("jalkesi001");
 int nXP=GetJournalQuestExperience("j_yuanti");

 AssignCommand(oJalk,ClearAllActions());
 FireHenchman(oPC,oJalk);
 SetPlotFlag(oJalk,TRUE);
 SetModuleXPScale(nScale);
 SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchman");
 AddJournalQuestEntry("j_yuanti",8,oPC);
 SetLocalInt(oJalk,"PCTALK",3);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
