void main()
{
 object oPC=GetPCSpeaker();
 string sItem=GetLocalString(OBJECT_SELF,"MYITEM");
 object oItem=GetItemPossessedBy(oPC,sItem);
 int nXP=GetJournalQuestExperience("j_revring");

 GiveXPToCreature(oPC,nXP/2);
 SetPlotFlag(oItem,FALSE);
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
}
