void main()
{
 object oPC=GetPCSpeaker();
 object oBush=GetObjectByTag("pl_sdruid001");
 object oWPA=GetObjectByTag("wp_dr_sdruid001");
 object oWPB=GetObjectByTag("wp_dr_sdruid002");
 object oWPC=GetObjectByTag("wp_dr_sdruid004");
 int nDone=GetLocalInt(GetModule(),"FEYQUEST");
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_fey");
 int nXP=GetJournalQuestExperience("j_fey");

 if (nDone < 1)
  {
   SetUseableFlag(oBush,TRUE);
   SetMapPinEnabled(oWPA,1);
   SetMapPinEnabled(oWPB,1);
   SetMapPinEnabled(oWPC,1);
   SendMessageToPC(oPC,"You have found a path to some hidden Shadow Druids.");
   GiveXPToCreature(oPC,nXP/3);
   SetLocalInt(GetModule(),"FEYQUEST",1);

   if (nJournal==1)
    AddJournalQuestEntry("j_fey",3,oPC);

   else
    AddJournalQuestEntry("j_fey",2,oPC);
  }

}
