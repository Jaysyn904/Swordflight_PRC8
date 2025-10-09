void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(OBJECT_SELF,"NW_WMGWN007"); //Wand of Lightning nw_wmgwn007
 int nXP=GetJournalQuestExperience("j_eequest");

 ActionGiveItem(oItem,oPC);
 GiveXPToCreature(oPC,nXP/2);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
