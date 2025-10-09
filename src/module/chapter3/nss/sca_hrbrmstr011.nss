void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_raythan");
 object oBag=GetItemPossessedBy(OBJECT_SELF,"debtbag001");

 AddJournalQuestEntry("j_raythan",5,oPC);
 DestroyObject(oBag);
 CreateItemOnObject("debtbag001",oPC);
 GiveXPToCreature(oPC,nXP/2);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
