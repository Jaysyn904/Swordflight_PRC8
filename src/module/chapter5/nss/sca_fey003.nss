void main()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_fey");
 int nXP=GetJournalQuestExperience("j_fey");

   if (GetLocalInt(GetModule(),"DAINALA")==1)
    AddJournalQuestEntry("j_fey",8,oPC);

   else if (nJournal==3)
    AddJournalQuestEntry("j_fey",6,oPC);

   else
    AddJournalQuestEntry("j_fey",4,oPC);

   SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
