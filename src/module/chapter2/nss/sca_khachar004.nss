void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_khach");

 GiveXPToCreature(oPC,nXP/2);
 GiveGoldToCreature(oPC,300);
 SetLocalInt(OBJECT_SELF,"REPORT",TRUE);
}
