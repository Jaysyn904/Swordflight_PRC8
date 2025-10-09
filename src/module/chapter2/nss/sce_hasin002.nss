void main()
{
 object oPC=GetPCSpeaker();
 object oSelf=OBJECT_SELF;
 object oSekaya=GetObjectByTag("hasin002");
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_hasin");
 int nTalk=GetLocalInt(oSelf,"PCTALK");
 object oMove=GetObjectByTag("wp_hasin001");
 int nXP=GetJournalQuestExperience("j_hasin")/5;

 if (nTalk < 2)
  return;

 if (GetLocalInt(oSekaya,"PCTALK")==3)
  return;

 if (nQuest < 10)
  {
   AddJournalQuestEntry("j_hasin",10,oPC);
   GiveXPToCreature(oPC,nXP+25);
   SendMessageToPC(oPC,"You have found Aladar Hasin and seen him freed.");
   SetLocalInt(oSekaya,"PCTALK",2);
   SetPlotFlag(oSelf,TRUE);
   ActionMoveAwayFromObject(oPC,FALSE,15.0);
   DelayCommand(5.0,ActionJumpToObject(oMove));
  }
}
