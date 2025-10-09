void main()
{
 object oPC=GetFirstPC();
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");
 string sJournal=GetLocalString(OBJECT_SELF,"MYJOURNAL");
 int nXP=GetJournalQuestExperience(sJournal);
 string sPort=GetLocalString(OBJECT_SELF,"MYPORT");
 object oPort=GetNearestObjectByTag(sPort);

 if (nTalk==1)
  {
   SetLocalInt(oPort,"PCTALK",0);
   SetLocalInt(OBJECT_SELF,"PCTALK",2);
   AddJournalQuestEntry(sJournal,1,oPC);
   GiveXPToCreature(oPC,nXP/12);
  }
}
