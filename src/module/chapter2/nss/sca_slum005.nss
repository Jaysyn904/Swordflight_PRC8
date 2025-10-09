//Fire henchman
#include "x0_i0_henchman"

void main()
{
 object oPC=GetPCSpeaker();
 int nScale=GetModuleXPScale()-2;
 object oHome=GetObjectByTag("wp_henrogpt001");
 object oChel=GetObjectByTag("chelys001");
 int nXP=GetJournalQuestExperience("j_ilmt");
 //string sTag=GetTag(OBJECT_SELF);
 //object oMod=GetModule();

 SetLocalInt(oChel,"X2_HENCH_STEALTH_MODE",0);
 AssignCommand(oChel,ClearAllActions());
 FireHenchman(oPC,oChel);
 SetPlotFlag(oChel,TRUE);
 SetModuleXPScale(nScale);
 SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchman");
 AssignCommand(oChel,ActionMoveAwayFromObject(oPC,TRUE,5.0));
 DelayCommand(1.0,AssignCommand(oChel,JumpToObject(oHome)));
 GiveXPToCreature(oPC,nXP/5);
 AddJournalQuestEntry("j_ilmtA",7,oPC);
 AddJournalQuestEntry("j_chelys",2,oPC);
 SetLocalInt(oChel,"SPELLSET",FALSE);
 SetLocalInt(oChel,"PCTALK",2);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 SetLocalInt(OBJECT_SELF, "X2_HENCH_STEALTH_MODE", 0);
}
