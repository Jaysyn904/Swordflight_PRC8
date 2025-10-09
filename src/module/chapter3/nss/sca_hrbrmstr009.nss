void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_hrbrship");

 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
}
