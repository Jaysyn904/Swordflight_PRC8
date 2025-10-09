void main()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_tyrswr");
 object oLever=GetObjectByTag("pl_swrlvr301");

 if (nJournal==2)
  {
   AddJournalQuestEntry("j_tyrswr",3,oPC);
  }

 else
  {
   AddJournalQuestEntry("j_tyrswr",1,oPC);
  }

 SetLocalInt(oLever,"PCTALK",1);
}
