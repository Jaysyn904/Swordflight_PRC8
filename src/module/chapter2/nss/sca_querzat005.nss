void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"qrztsupply001");
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_querzat");
 int nXP=GetJournalQuestExperience("j_querzat");

 DestroyObject(oItem);
 GiveXPToCreature(oPC,nXP/3);

 if (nJournal==1)
  AddJournalQuestEntry("j_querzat",4,oPC);

 else if (nJournal==2)
  AddJournalQuestEntry("j_querzat",6,oPC);

 else if (nJournal==3)
  AddJournalQuestEntry("j_querzat",7,oPC);

 else if (nJournal==5)
  AddJournalQuestEntry("j_querzat",8,oPC);
}
