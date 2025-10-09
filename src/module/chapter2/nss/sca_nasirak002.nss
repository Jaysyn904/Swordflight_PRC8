void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_ilmt");

 SendMessageToPC(oPC,"You have completed one of Nasirak's missions.");
 GiveXPToCreature(oPC,nXP/5);
}
