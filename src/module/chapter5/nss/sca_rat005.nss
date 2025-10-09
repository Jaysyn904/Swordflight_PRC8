void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_reevor");

 GiveXPToCreature(oPC,nXP);
 GiveGoldToCreature(oPC,3);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
