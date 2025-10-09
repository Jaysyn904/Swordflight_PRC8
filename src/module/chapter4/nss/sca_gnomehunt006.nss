void main()
{
 object oPC=GetPCSpeaker();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_gnomehunt");
 int nXP=GetJournalQuestExperience("j_gnomehunt");

 if (nQuest < 2)
  AddJournalQuestEntry("j_gnomehunt",2,oPC);

 else if (nQuest==3)
  AddJournalQuestEntry("j_gnomehunt",6,oPC);

 else if (nQuest==4)
  AddJournalQuestEntry("j_gnomehunt",7,oPC);

 else if (nQuest==5)
  AddJournalQuestEntry("j_gnomehunt",8,oPC);

 else if (nQuest==9)
  AddJournalQuestEntry("j_gnomehunt",12,oPC);

 else if (nQuest==10)
  AddJournalQuestEntry("j_gnomehunt",13,oPC);

 else if (nQuest==11)
  AddJournalQuestEntry("j_gnomehunt",14,oPC);

 else if (nQuest > 11 && nQuest < 16)
  AddJournalQuestEntry("j_gnomehunt",16,oPC);

 GiveXPToCreature(oPC,nXP/6);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 SetLocalInt(GetModule(),"SCHNELLAFOUND",1);
}
