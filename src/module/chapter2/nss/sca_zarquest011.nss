void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_swordlore");

 SendMessageToPC(oPC,"You have learned much about the history of Kalomas Zekar's sword.");
 GiveXPToCreature(oPC,nXP);
}
