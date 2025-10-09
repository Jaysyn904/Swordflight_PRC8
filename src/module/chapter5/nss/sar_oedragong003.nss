void main()
{
 object oEnter=GetEnteringObject();
 int nQuest=GetLocalInt(oEnter,"NW_JOURNAL_ENTRYj_tkeep");
 object oPort=GetObjectByTag("pl_portal006");

 if (!GetIsPC(oEnter))
  return;

 if (nQuest==1)
  {
   AddJournalQuestEntry("j_tkeep",2,oEnter);
   DestroyObject(oPort,0.1);
  }
}
