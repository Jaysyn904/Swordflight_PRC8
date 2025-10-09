void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_bat");

 GiveXPToCreature(oPC,nXP);
 GiveGoldToCreature(oPC,75);
}
