void main()
{
 object oPC=GetFirstPC();
 int nStage=GetLocalInt(OBJECT_SELF,"STAGE");
 object oIram=GetObjectByTag("iram001");

 if (nStage==1)
  {
   SetLocalInt(OBJECT_SELF,"STAGE",2);
   SetLocalInt(oIram,"PCTALK",2);
   AssignCommand(oIram,SpeakString("You have waited long enough. Please come speak with me."));
   AddJournalQuestEntry("j_monk",7,oPC);
  }
}
