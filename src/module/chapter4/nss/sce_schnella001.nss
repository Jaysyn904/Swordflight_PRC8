void main()
{
 object oPC=GetFirstPC();
 int nCount=GetLocalInt(OBJECT_SELF,"PCTALK");
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_schnella");

 if (nCount==1 && nJournal < 1)
  AddJournalQuestEntry("j_schnella",1,oPC);
}
