void main()
{
 object oPC=GetPCSpeaker();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_hasin");
 int nXP=GetJournalQuestExperience("j_hasin");
 object oNote=GetObjectByTag("wp_hasin009");
 object oKey=GetItemPossessedBy(GetObjectByTag("servant005"),"terozkey001");

 if (nQuest >= 7)
  return;

 SendMessageToPC(oPC,"You have furthered the investigation.");
 GiveXPToCreature(oPC,nXP/5);
 SetMapPinEnabled(oNote,1);
 SetDroppableFlag(oKey,TRUE);

 if (nQuest==6)
  AddJournalQuestEntry("j_hasin",8,oPC);

 else
  AddJournalQuestEntry("j_hasin",7,oPC);

 if (GetLocalInt(GetModule(),"SCHOLARAREA")==FALSE)
  {
   SetLocalInt(GetModule(),"SCHOLARAREA",TRUE);
   SendMessageToPC(oPC,"You now have access to the Scholar's Corner area.");
  }
}
