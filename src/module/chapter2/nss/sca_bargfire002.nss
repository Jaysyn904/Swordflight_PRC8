//Fire Barghun and have him leave
#include "x0_i0_henchman"

void main()
{
 object oPC=GetPCSpeaker();
 object oBar=GetObjectByTag("barghun001");
 object oHome=GetObjectByTag("wp_bargpt001");
 int nScale=GetModuleXPScale()-2;
 int nAsc=GetAssociateType(oBar);
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_barghun");
 int nXP=GetJournalQuestExperience("j_barghun");

 AssignCommand(oBar,ClearAllActions());

 if (nAsc==ASSOCIATE_TYPE_HENCHMAN)
  {
   SetLocalInt(oBar,"X2_HENCH_STEALTH_MODE",0);
   FireHenchman(oPC,oBar);
   SetModuleXPScale(nScale);
   SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchman");
  }

 if (nJournal < 2)
  {
   GiveXPToCreature(oPC,nXP);
   AddJournalQuestEntry("j_barghun",2,oPC);
   SetLocalInt(oBar,"GOLDTAKE",300);
  }

 SetPlotFlag(oBar,TRUE);
 AssignCommand(oBar,ActionMoveAwayFromObject(oPC,TRUE,5.0));
 AssignCommand(oBar,DelayCommand(1.0,JumpToObject(oHome)));
}
