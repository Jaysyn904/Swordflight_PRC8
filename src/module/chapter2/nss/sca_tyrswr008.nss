void main()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_tyrswr");
 int nReward=GetJournalQuestExperience("j_tyrswr");
 int nAlign=GetAlignmentGoodEvil(oPC);

 GiveXPToCreature(oPC,nReward);
 GiveGoldToCreature(oPC,nReward);

 /*if (nJournal==8)
  AddJournalQuestEntry("j_tyrswr",15,oPC);

 else*/ if (nJournal==9)
  AddJournalQuestEntry("j_tyrswr",13,oPC);

 else if (nJournal==12)
   AddJournalQuestEntry("j_tyrswr",14,oPC);

 else if (nJournal==7 && nAlign==ALIGNMENT_NEUTRAL)
   AddJournalQuestEntry("j_tyrswr",13,oPC);

 else
  AddJournalQuestEntry("j_tyrswr",15,oPC);
}
