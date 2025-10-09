void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_druin");

 CreateItemOnObject("dwarfkey001",oPC);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
