void main()
{
 object oPC=GetLastOpenedBy();
 int nXP=GetJournalQuestExperience("j_gorzhunD");

 if (GetAssociateType(oPC) != ASSOCIATE_TYPE_NONE)
  oPC=GetMaster(oPC);

 AddJournalQuestEntry("j_gorzhunD",3,oPC);
 GiveXPToCreature(oPC,nXP);
}
