void main()
{
 object oPC=GetPCSpeaker();
 int nGuard=GetLocalInt(GetModule(),"WATCHHQAREA");
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_zartrain");
 int nXP=GetJournalQuestExperience("j_zartrain");

 if (nJournal < 1)
  return;

 if (nTalk >= 1)
  return;

 CreateItemOnObject("dungeonpass001",oPC);
 GiveXPToCreature(oPC,nXP/5);
 AddJournalQuestEntry("j_zartrain",2,oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);

 if (nGuard==FALSE)
  {
   SetLocalInt(GetModule(),"WATCHHQAREA",TRUE);
   SendMessageToPC(oPC,"You now have access to the City Watch Headquarters Area.");
  }
}
