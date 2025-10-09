void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"lycanbook001");
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_querzat");
 int nXP=GetJournalQuestExperience("j_querzat");

 DestroyObject(oItem);
 GiveXPToCreature(oPC,nXP/3);

 if (nJournal==1)
  AddJournalQuestEntry("j_querzat",3,oPC);

 else if (nJournal==2)
  AddJournalQuestEntry("j_querzat",5,oPC);

 else if (nJournal==4)
  AddJournalQuestEntry("j_querzat",7,oPC);

 else if (nJournal==6)
  AddJournalQuestEntry("j_querzat",8,oPC);
}
