void main()
{
 object oPC=GetPCSpeaker();
 object oStain=GetObjectByTag("pl_altarstain101");
 int nXP=GetJournalQuestExperience("j_tyrshrine");

 DestroyObject(oStain);
 GiveXPToCreature(oPC,nXP/4);
}
