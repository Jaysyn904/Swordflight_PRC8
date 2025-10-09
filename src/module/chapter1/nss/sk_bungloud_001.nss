//Bunglo's User Defined Script

void main()
{
 object oPC=GetFirstPC();
 int nUser=GetUserDefinedEventNumber();
 int nFollow=GetLocalInt(OBJECT_SELF,"FOLLOW");
 //int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_sewer1");
 string sArea=GetTag(GetArea(OBJECT_SELF));
 object oBinga=GetObjectByTag("bofmer001");
 object oMove=GetNearestObjectByTag("innnote001");
 object oJump=GetObjectByTag("bunglopt001");

 if (nUser==100)
  {
   SetPlotFlag(OBJECT_SELF,TRUE);
   SetLocalInt(OBJECT_SELF,"PCTALK",2);
   SetLocalInt(oBinga,"PCTALK",2);
   AddJournalQuestEntry("j_sewer1",3,oPC);
   SpeakString("And here we are at the inn! Thanks for your help, I can find my own way from here.");
   ActionMoveToObject(oMove,TRUE);
   ActionSpeakString("Back at last! Think I'll get myself an ale.");
   ActionJumpToObject(oJump);
  }

 if (nUser==EVENT_HEARTBEAT && nFollow==1 && sArea=="sewer001")
  {
   ActionForceFollowObject(oPC,5.0);
  }

}
