void main()
{
 object oEnter=GetEnteringObject();
 object oSource=GetObjectByTag("pl_dgsource001");
 location lPillar=GetLocation(GetObjectByTag("pl_dragong001"));
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nQuest=GetLocalInt(oEnter,"NW_JOURNAL_ENTRYj_tkeep");
 object oPort=GetObjectByTag("pl_portal006");

 if (!GetIsPC(oEnter))
  return;

 if (nDone==FALSE)
  {
   CreateObject(OBJECT_TYPE_PLACEABLE,"sparkpurple001",lPillar);
   SignalEvent(oSource,EventUserDefined(100));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 if (nQuest==1)
  {
   AddJournalQuestEntry("j_tkeep",2,oEnter);
   DestroyObject(oPort,0.1);
  }
}
