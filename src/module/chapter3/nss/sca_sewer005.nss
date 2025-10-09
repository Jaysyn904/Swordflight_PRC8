void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_zemquin");
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_zemquin");
 int nCount=GetLocalInt(OBJECT_SELF,"FIX");
 object oMachine=GetNearestObjectByTag("pl_swrmachine001");

 SetLocalInt(oMachine,"FIX",1);
 SetLocalInt(OBJECT_SELF,"FIX",nCount+1);
 GiveXPToCreature(oPC,nXP/4);

 if (nQuest==1)
  AddJournalQuestEntry("j_zemquin",4,oPC);

 else if (nQuest==2)
  AddJournalQuestEntry("j_zemquin",7,oPC);

 else if (nQuest==3)
  AddJournalQuestEntry("j_zemquin",9,oPC);

 else if (nQuest==5)
  AddJournalQuestEntry("j_zemquin",11,oPC);

 else if (nQuest==6)
  AddJournalQuestEntry("j_zemquin",12,oPC);

 else if (nQuest==8)
  AddJournalQuestEntry("j_zemquin",14,oPC);

 else if (nQuest==10)
  AddJournalQuestEntry("j_zemquin",15,oPC);
}
