void main()
{
 object oPC=GetLastUsedBy();
 object oExamine=OBJECT_SELF;
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_zemquin");
 int nXP=GetJournalQuestExperience("j_zemquin");

 if (nQuest < 1 || GetLocalInt(OBJECT_SELF,"FIX") > 0)
  AssignCommand(oPC,ActionExamine(oExamine));

 else if (!IsInConversation(OBJECT_SELF))
  {
   ActionStartConversation(oPC);
  }
}
