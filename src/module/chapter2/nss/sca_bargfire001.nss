//Fire Barghun and have him leave
#include "x0_i0_henchman"

void main()
{
 object oPC=GetPCSpeaker();
 object oHome=GetObjectByTag("wp_bargpt001");
 int nScale=GetModuleXPScale()-2;
 int nAsc=GetAssociateType(OBJECT_SELF);
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_barghun");
 int nXP=GetJournalQuestExperience("j_barghun");

 ClearAllActions();

 if (nAsc==ASSOCIATE_TYPE_HENCHMAN)
  {
   SetLocalInt(OBJECT_SELF,"X2_HENCH_STEALTH_MODE",0);
   FireHenchman(oPC);
   SetModuleXPScale(nScale);
   SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchman");
  }

 if (nJournal < 2)
  {
   GiveXPToCreature(oPC,nXP);
   AddJournalQuestEntry("j_barghun",2,oPC);
   SetLocalInt(OBJECT_SELF,"GOLDTAKE",300);
  }

 SetPlotFlag(OBJECT_SELF,TRUE);
 ActionMoveAwayFromObject(oPC,TRUE,5.0);
 DelayCommand(1.0, JumpToObject(oHome));
}
