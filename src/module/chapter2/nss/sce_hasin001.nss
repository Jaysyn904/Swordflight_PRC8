void main()
{
 object oPC=GetPCSpeaker();
 object oSelf=OBJECT_SELF;
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_hasin");
 int nTalk=GetLocalInt(oSelf,"PCTALK");
 object oMove=GetObjectByTag("wp_hasin002");
 object oNoteA=GetObjectByTag("wp_hasin003");
 object oNoteB=GetObjectByTag("wp_hasin004");
 object oDoorA=GetObjectByTag("dr_hasin001");
 object oDoorB=GetObjectByTag("dr_lamash001");
 object oTrig=GetObjectByTag("tg_hasin001");

 if (nTalk < 1)
  return;

 if (nTalk==3)
  return;

 if (nJournal < 1)
  {
   AddJournalQuestEntry("j_hasin",1,oPC);
  }

 if (GetTag(GetArea(oSelf)) != "calimhouse003")
  {
   SetPlotFlag(oSelf,TRUE);
   SetMapPinEnabled(oNoteA,1);
   SetMapPinEnabled(oNoteB,1);
   SetLocked(oDoorA,FALSE);
   SetLocalInt(oDoorB,"PCTALK",1);
   SetLocalInt(oTrig,"ONCEDONE",TRUE);
   ActionMoveAwayFromObject(oPC,FALSE,10.0);
   DelayCommand(5.0,JumpToObject(oMove));
  }
}
