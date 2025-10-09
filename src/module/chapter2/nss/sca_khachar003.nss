void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_khach");

 SendMessageToPC(oPC,"You have avoided an ethically dubious entanglement.");
 GiveXPToCreature(oPC,nXP);
}
