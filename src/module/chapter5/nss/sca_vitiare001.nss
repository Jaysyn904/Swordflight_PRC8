void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_vitiare");
 location lFrm=GetLocation(GetObjectByTag("wp_farmer001"));

 CreateObject(OBJECT_TYPE_CREATURE,"farmer001",lFrm);
 SendMessageToPC(oPC,"You have found a clue that might lead to finidng Vitiare.");
 GiveXPToCreature(oPC,nXP/6);
}
