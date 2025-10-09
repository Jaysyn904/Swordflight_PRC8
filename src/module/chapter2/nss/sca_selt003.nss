void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_seltemple");

 GiveXPToCreature(oPC,nXP/2);
}
