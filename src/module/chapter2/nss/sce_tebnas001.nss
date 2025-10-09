void main()
{
 object oPC=GetFirstPC();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_mirgob");
 int nXP=GetJournalQuestExperience("j_evilarmy");

 if (GetLocalInt(OBJECT_SELF,"PCTALK") >=1)
  return;

 if (nJournal >= 1)
  {
   GiveXPToCreature(oPC,nXP/5);
   SetLocalInt(GetModule(),"GOBLINQUEST",1);
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
  }
}
