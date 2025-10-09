void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_airbattle");

 SetLocalInt(OBJECT_SELF,"PCTALK",0);
 GiveXPToCreature(oPC,nXP);
}
