void main()
{
 object oPC=GetPCSpeaker();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_hasin");
 int nXP=GetJournalQuestExperience("j_hasin");
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");
 object oNote=GetObjectByTag("wp_hasin007");
 object oDoor=GetObjectByTag("dr_hasin005");
 object oSpwn=GetObjectByTag("wp_hasin008");
 object oTrig=GetObjectByTag("tg_hasin002");

 if (nQuest < 5)
 {
  SetLocked(oDoor,FALSE);
  SetMapPinEnabled(oNote,1);
  CreateObject(OBJECT_TYPE_CREATURE,"feyar001",GetLocation(oSpwn));
  SendMessageToPC(oPC,"You have furthered the investigation.");
  GiveXPToCreature(oPC,nXP/5);
  SetLocalInt(OBJECT_SELF,"PCTALK",2);
  SetLocalInt(oTrig,"ONCEDONE",TRUE);

  if (nQuest==4)
   AddJournalQuestEntry("j_hasin",6,oPC);

  else
   AddJournalQuestEntry("j_hasin",5,oPC);
  }
}
