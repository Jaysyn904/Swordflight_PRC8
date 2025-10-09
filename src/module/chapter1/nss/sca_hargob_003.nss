void main()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_aranea");
 int nXP=GetJournalQuestExperience("j_aranea");

 if (nJournal < 1)
  {
   AddJournalQuestEntry("j_aranea",2,oPC);
   GiveXPToCreature(oPC,nXP);
   SendMessageToPC(oPC,"You have learned about Quirixea and the humanoid army.");
  }

 else if (nJournal == 1)
  {
   AddJournalQuestEntry("j_aranea",3,oPC);
   GiveXPToCreature(oPC,nXP);
   SendMessageToPC(oPC,"You have learned about Quirixea and the humanoid army.");
  }

}
