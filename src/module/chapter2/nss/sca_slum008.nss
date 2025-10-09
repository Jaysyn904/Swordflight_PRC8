void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_slumeeA");

 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",4);
}
