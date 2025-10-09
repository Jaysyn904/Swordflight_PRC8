void main()
{
 object oPC=GetPCSpeaker();
 int nGold=GetLocalInt(OBJECT_SELF,"GOLDREWARD");
 int nXP=GetJournalQuestExperience("j_hasin");

 GiveGoldToCreature(oPC,nGold);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
}
