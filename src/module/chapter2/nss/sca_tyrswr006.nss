void main()
{
 object oPC=GetPCSpeaker();
 int nReward=GetJournalQuestExperience("j_tyrswr");

 GiveXPToCreature(oPC,nReward);
 GiveGoldToCreature(oPC,nReward);
}
