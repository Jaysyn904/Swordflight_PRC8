void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_radazal");

 GiveGoldToCreature(oPC,nXP);
 GiveXPToCreature(oPC,nXP);
}
