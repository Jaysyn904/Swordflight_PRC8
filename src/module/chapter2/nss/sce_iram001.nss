void main()
{
 object oPC=GetPCSpeaker();
 int nState=GetLocalInt(OBJECT_SELF,"MONKSTATE");
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_monk");

 if (nState==1 && nJournal < 6)
  {
   object oNoteA=GetObjectByTag("wp_monktrain001");
   object oTriggerA=GetObjectByTag("tg_monktrain001");

   SetMapPinEnabled(oNoteA,1);
   SetLocalInt(oTriggerA,"STAGE",1);
   AddJournalQuestEntry("j_monk",6,oPC);
  }

 else if (nState==2 && nJournal < 8)
  {
   object oNoteB=GetObjectByTag("wp_monktrain002");
   object oTriggerB=GetObjectByTag("tg_monktrain002");

   SetMapPinEnabled(oNoteB,1);
   SetLocalInt(oTriggerB,"STAGE",1);
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
   AddJournalQuestEntry("j_monk",8,oPC);
  }

 else if (nState==3 && nJournal < 10)
  {
   SetLocalInt(OBJECT_SELF,"PCTALK",3);
   AddJournalQuestEntry("j_monk",10,oPC);
  }
}
