void main()
{
 object oPC=GetLastUnlocked();

 if (GetAssociateType(oPC) != ASSOCIATE_TYPE_NONE)
  oPC=GetMaster(oPC);

 SendMessageToPC(oPC,"You place the 'Orb of Sathras' in the indentation on the door, and this causes it to unlock.");
 AddJournalQuestEntry("j_sathrasorb",2,oPC);
 GiveXPToCreature(oPC,100);
}
