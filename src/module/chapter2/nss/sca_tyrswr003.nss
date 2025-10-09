void main()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_tyrswr");
 object oLever=GetObjectByTag("pl_swrlvr301");

 if (nJournal==1)
  {
   AddJournalQuestEntry("j_tyrswr",3,oPC);
  }

 else
  {
   AddJournalQuestEntry("j_tyrswr",2,oPC);
  }

 SetLocalInt(oLever,"PCTALK",1);
}
