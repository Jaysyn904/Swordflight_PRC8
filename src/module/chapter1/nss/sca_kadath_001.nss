void main()
{
 object oPC=GetPCSpeaker();
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nTalk < 1)
 {
  CreateItemOnObject("plotbag001",oPC,1);
  SetMapPinEnabled(GetObjectByTag("carpoint001"),1);
  SetMapPinEnabled(GetObjectByTag("carpoint002"),1);
  AddJournalQuestEntry("j_guard",4,oPC);
  AddJournalQuestEntry("j_zarala",3,oPC);
  AddJournalQuestEntry("j_water",1,oPC);
  SetLocalInt(OBJECT_SELF,"PCTALK",1);
  ActionSpeakString("I'll see you at my camp.");
  ActionMoveToObject(GetObjectByTag("carpoint002"));
  DelayCommand(25.0,JumpToObject(GetObjectByTag("kadathpost001")));
 }

 else if (nTalk==3 && GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_ruins") < 1)
  {
   AddJournalQuestEntry("j_ruins",1,oPC);
  }
}
