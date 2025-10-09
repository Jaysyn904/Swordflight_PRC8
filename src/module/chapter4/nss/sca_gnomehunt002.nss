void main()
{
 object oPC=GetPCSpeaker();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_gnomehunt");
 int nXP=GetJournalQuestExperience("j_gnomehunt");

 if (nQuest < 2)
  AddJournalQuestEntry("j_gnomehunt",4,oPC);

 else if (nQuest==2)
  AddJournalQuestEntry("j_gnomehunt",7,oPC);

 else if (nQuest==3)
  AddJournalQuestEntry("j_gnomehunt",9,oPC);

 else if (nQuest==5)
  AddJournalQuestEntry("j_gnomehunt",11,oPC);

 else if (nQuest==6)
  AddJournalQuestEntry("j_gnomehunt",12,oPC);

 else if (nQuest==8)
  AddJournalQuestEntry("j_gnomehunt",14,oPC);

 else if (nQuest==10)
  AddJournalQuestEntry("j_gnomehunt",15,oPC);

 else if (nQuest > 11 && nQuest < 16)
  AddJournalQuestEntry("j_gnomehunt",16,oPC);

 GiveXPToCreature(oPC,nXP/6);
 AddJournalQuestEntry("j_gnomearm",1,oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
  SetLocalInt(GetModule(),"SCHNABARFOUND",1);
}
