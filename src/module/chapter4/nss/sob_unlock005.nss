void main()
{
 object oPC=GetLastUnlocked();
 int nXP=GetJournalQuestExperience("j_kuokey");

 if (GetAssociateType(oPC) != ASSOCIATE_TYPE_NONE)
  oPC=GetMaster(oPC);

 AddJournalQuestEntry("j_kuokey",2,oPC);
 SendMessageToPC(oPC,"You have opened a very important door.");
 GiveXPToCreature(oPC,nXP);
}
