void main()
{
 object oPC=GetLastUnlocked();
 int nXP=GetJournalQuestExperience("j_trapabyss");

 if (GetAssociateType(oPC) != ASSOCIATE_TYPE_NONE)
  oPC=GetMaster(oPC);

 AddJournalQuestEntry("j_trapabyss",3,oPC);
 SendMessageToPC(oPC,"You have escaped.");
 GiveXPToCreature(oPC,nXP);
}
