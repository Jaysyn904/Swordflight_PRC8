void main()
{
 object oPC=GetPCSpeaker();
 object oJump=GetObjectByTag("wp_udarke001");
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_hidefort");
 int nXP=GetJournalQuestExperience("j_hidefort");

 AssignCommand(oPC,JumpToObject(oJump));

 if (nQuest < 3)
  {
   AddJournalQuestEntry("j_hidefort",4,oPC);
   GiveXPToCreature(oPC,nXP/6);
  }
}
