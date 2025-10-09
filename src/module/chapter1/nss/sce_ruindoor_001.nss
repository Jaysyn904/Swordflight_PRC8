void main()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_door");
 //object oNote=GetItemPossessedBy(oPC,"doornote001");

 if (nJournal < 1)
  {
   SetTime(GetTimeHour()+1,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
   CreateItemOnObject("doornote001",oPC,1);
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
   AddJournalQuestEntry("j_door",1,oPC);
   SpeakString("You copy the writing on the door, so that you can later show it to Kadath.");
  }
}
