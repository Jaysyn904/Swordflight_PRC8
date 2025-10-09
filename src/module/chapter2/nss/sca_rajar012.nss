void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_wererat");
 int nGold=GetLocalInt(OBJECT_SELF,"GOLDREWARD");

 GiveGoldToCreature(oPC,nGold);
 GiveXPToCreature(oPC,nXP/2);
}
