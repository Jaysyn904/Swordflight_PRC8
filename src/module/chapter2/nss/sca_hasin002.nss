void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_hasin");
 object oWPa=GetObjectByTag("wp_hasin005");
 object oWPb=GetObjectByTag("wp_hasin006");
 object oDoor=GetObjectByTag("dr_drash001");
 object oTrig=GetObjectByTag("tg_trmsg001");
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_hasin");

 if (nJournal < 3)
  {
   SendMessageToPC(oPC,"You have furthered the investigation.");
   GiveXPToCreature(oPC,nXP/5);
   SetMapPinEnabled(oWPa,1);
   SetMapPinEnabled(oWPb,1);
   SetLocalInt(oDoor,"PCTALK",1);
   SetLocalInt(oTrig,"ONCEDONE",0);
   SetLocalInt(OBJECT_SELF,"PCTALK",2);
   AddJournalQuestEntry("j_hasin",3,oPC);
  }
}
