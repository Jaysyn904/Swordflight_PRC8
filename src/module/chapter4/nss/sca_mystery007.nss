void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_orbmerch");

 CreateItemOnObject("orbmagic002",oPC);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
