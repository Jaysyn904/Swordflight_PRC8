void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_broadfoot");

 CreateItemOnObject("banditkey002",oPC);
 GiveXPToCreature(oPC,nXP/3);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
