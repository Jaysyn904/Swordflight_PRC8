void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"segring001");
 int nXP=GetJournalQuestExperience("j_segring");

 DestroyObject(oItem);
 GiveXPToCreature(oPC,nXP);
 GiveGoldToCreature(oPC,50);
 CreateItemOnObject("snack001",oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",0);
}
