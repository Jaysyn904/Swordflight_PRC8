void main()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_fey");
 int nXP=GetJournalQuestExperience("j_fey");

   if (nJournal==5)
    AddJournalQuestEntry("j_fey",7,oPC);

   else if (nJournal==4)
    AddJournalQuestEntry("j_fey",6,oPC);

   else if (nJournal==2)
    AddJournalQuestEntry("j_fey",3,oPC);

   else
    AddJournalQuestEntry("j_fey",1,oPC);

   SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
