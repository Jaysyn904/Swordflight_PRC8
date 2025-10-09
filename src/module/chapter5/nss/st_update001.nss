void main()
{
 object oPC=GetEnteringObject();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_abyssD");

 if (!GetIsPC(oPC))
  return;

 else if (nQuest < 2)
  AddJournalQuestEntry("j_abyssD",2,oPC);
}
