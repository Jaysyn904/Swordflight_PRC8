void main()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_tyrswr");
 int nReward=GetJournalQuestExperience("j_tyrswr")/2;

 GiveXPToCreature(oPC,nReward);
 GiveGoldToCreature(oPC,nReward);

 if (nJournal==7)
  AddJournalQuestEntry("j_tyrswr",11,oPC);

 else if (nJournal==9)
  AddJournalQuestEntry("j_tyrswr",12,oPC);

 else if (nJournal==13)
   AddJournalQuestEntry("j_tyrswr",14,oPC);
}
