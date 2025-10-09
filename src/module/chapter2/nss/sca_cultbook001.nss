void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_cultbook");

 GiveXPToCreature(oPC,nXP/2);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
