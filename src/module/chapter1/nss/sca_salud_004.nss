void main()
{
 object oPC=GetPCSpeaker();
 int iXP=GetJournalQuestExperience("j_rats");
 GiveGoldToCreature(oPC,550);
 GiveXPToCreature(oPC,iXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",4);
}
