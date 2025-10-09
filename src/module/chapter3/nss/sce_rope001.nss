//Fire henchman
#include "x0_i0_henchman"

void main()
{
 object oPC=GetFirstPC();
 int nScale=GetModuleXPScale()-2;
 object oMod=GetModule();
 object oJalk=GetObjectByTag("jalkesi001");
 int nXP=GetJournalQuestExperience("j_yuanti");
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_yuanti");

 if (nQuest==7)
  {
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
}
