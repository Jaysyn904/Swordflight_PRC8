void main()
{
 object oPC=GetPCSpeaker();
 int nReward=GetJournalQuestExperience("j_duergar");

 AddJournalQuestEntry("j_duergar",4,oPC);
 GiveXPToCreature(oPC,nReward);
}
