void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_orcraid");
 int nGold=GetLocalInt(OBJECT_SELF,"GOLDTAKE");

 GiveGoldToCreature(oPC,nGold);
 GiveXPToCreature(oPC,nXP/2);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
