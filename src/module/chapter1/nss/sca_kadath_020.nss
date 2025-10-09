void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_ruins");

 GiveGoldToCreature(oPC,500);
 GiveXPToCreature(oPC,nXP*5);
 SetLocalInt(OBJECT_SELF,"PCTALK",4);
}
