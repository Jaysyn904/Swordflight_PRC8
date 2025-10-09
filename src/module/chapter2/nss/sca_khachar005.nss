void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_khach");

 GiveXPToCreature(oPC,nXP);
 GiveGoldToCreature(oPC,400);
 SetLocalInt(OBJECT_SELF,"REPORT",TRUE);
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
}
