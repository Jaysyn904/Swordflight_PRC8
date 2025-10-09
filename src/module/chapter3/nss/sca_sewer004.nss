void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_zemquin");
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_zemquin");
 int nCount=GetLocalInt(OBJECT_SELF,"FIX");
 object oMachine=GetNearestObjectByTag("pl_swrmachine004");

 SetLocalInt(oMachine,"FIX",2);
 SetLocalInt(OBJECT_SELF,"FIX",nCount+1);
 GiveXPToCreature(oPC,nXP/4);

 if (nQuest==1)
  AddJournalQuestEntry("j_zemquin",3,oPC);

 else if (nQuest==2)
  AddJournalQuestEntry("j_zemquin",6,oPC);

 else if (nQuest==4)
  AddJournalQuestEntry("j_zemquin",9,oPC);

 else if (nQuest==5)
  AddJournalQuestEntry("j_zemquin",10,oPC);

 else if (nQuest==7)
  AddJournalQuestEntry("j_zemquin",12,oPC);

 else if (nQuest==8)
  AddJournalQuestEntry("j_zemquin",13,oPC);

 else if (nQuest==11)
  AddJournalQuestEntry("j_zemquin",15,oPC);
}
