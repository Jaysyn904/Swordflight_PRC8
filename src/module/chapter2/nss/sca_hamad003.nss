void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_fireorder");

 GiveGoldToCreature(oPC,nXP);
 GiveXPToCreature(oPC,nXP);
}
