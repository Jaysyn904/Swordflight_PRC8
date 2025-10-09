void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"NW_IT_MSMLMISC23");
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_querzat");
 int nXP=GetJournalQuestExperience("j_querzat");

 DestroyObject(oItem);
 GiveXPToCreature(oPC,nXP/3);
 SetLocalInt(OBJECT_SELF,"BELLADONNA",TRUE);

 if (nJournal==1)
  AddJournalQuestEntry("j_querzat",2,oPC);

 else if (nJournal==3)
  AddJournalQuestEntry("j_querzat",5,oPC);

 else if (nJournal==4)
  AddJournalQuestEntry("j_querzat",6,oPC);

 else if (nJournal==7)
  AddJournalQuestEntry("j_querzat",8,oPC);
}
