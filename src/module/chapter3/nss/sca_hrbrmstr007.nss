void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_hrbrship");
 object oScroll=GetItemPossessedBy(OBJECT_SELF,"NW_IT_SPARSCR309");

 GiveXPToCreature(oPC,nXP);
 DestroyObject(oScroll);
 CreateItemOnObject("nw_it_sparscr309",oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
}
