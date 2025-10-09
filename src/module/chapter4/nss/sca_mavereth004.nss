void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_mavitem");
 object oOrb=GetItemPossessedBy(OBJECT_SELF,"orbmagic001");

 DestroyObject(oOrb);
 CreateItemOnObject("orbmagic001",oPC);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
