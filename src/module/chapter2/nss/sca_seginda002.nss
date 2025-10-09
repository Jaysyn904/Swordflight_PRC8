void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"segring001");
 int nXP=GetJournalQuestExperience("j_segring");

 DestroyObject(oItem);
 GiveXPToCreature(oPC,20+nXP);
 GiveGoldToCreature(oPC,300);
 SetLocalInt(OBJECT_SELF,"PCTALK",0);
}
