void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_ilmt");

 GiveGoldToCreature(oPC,nXP*2);
 GiveXPToCreature(oPC,nXP/2);
}
