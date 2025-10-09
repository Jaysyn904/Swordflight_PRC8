void main()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_ilmtC");
 int nXP=GetJournalQuestExperience("j_ilmt");

 if (nJournal==1)
  {
   AddJournalQuestEntry("j_ilmtC",2,oPC);
  }

 SetLocalInt(GetModule(),"RATCAPTIVE",1);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 SendMessageToPC(oPC,"You have freed the wererat's captives.");
 GiveXPToCreature(oPC,nXP/5);
}
