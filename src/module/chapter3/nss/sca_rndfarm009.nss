void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_rndfarm");

 CreateItemOnObject("gobmap003",oPC);
 GiveXPToCreature(oPC,nXP/4);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
