void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_dryad");
 object oGemA=GetItemPossessedBy(OBJECT_SELF,"NW_IT_GEM010");
 object oGemB=GetItemPossessedBy(OBJECT_SELF,"NW_IT_GEM005");

 GiveXPToCreature(oPC,nXP);
 ActionGiveItem(oGemA,oPC);
 ActionGiveItem(oGemB,oPC);
 //CreateItemOnObject("nw_it_gem010",oPC,1);
 //CreateItemOnObject("nw_it_gem005",oPC,1);
 CreateItemOnObject("nw_it_gem001",oPC,2);
 CreateItemOnObject("nw_it_msmlmisc19",oPC);
 CreateItemOnObject("nw_it_msmlmisc19",oPC);
 CreateItemOnObject("nw_it_msmlmisc19",oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
}
