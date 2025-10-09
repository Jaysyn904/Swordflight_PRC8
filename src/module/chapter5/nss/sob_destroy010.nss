void main()
{
 object oPC=GetLastKiller();
 int nXP=GetJournalQuestExperience("j_abyssD");
 int nAsc=GetAssociateType(oPC);
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_deva");

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 AddJournalQuestEntry("j_abyssD",4,oPC);
 GiveXPToCreature(oPC,nXP);

 if (nQuest < 4)
   AddJournalQuestEntry("j_deva",6,oPC);
}
