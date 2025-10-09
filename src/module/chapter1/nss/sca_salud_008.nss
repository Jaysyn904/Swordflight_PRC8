void main()
{
 object oPC=GetPCSpeaker();
 int iXP=GetJournalQuestExperience("j_rats");
 GiveGoldToCreature(oPC,250);
 GiveXPToCreature(oPC,iXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",4);
}
