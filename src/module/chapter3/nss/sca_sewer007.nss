void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_zemquin");

 CreateItemOnObject("zapstick001",oPC);
 DestroyObject(GetItemPossessedBy(OBJECT_SELF,"zapstick001"));
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
