void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_firegiant");
 int nGold=GetLocalInt(OBJECT_SELF,"GOLDREWARD");

 GiveXPToCreature(oPC,nXP);
 GiveGoldToCreature(oPC,nGold);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
