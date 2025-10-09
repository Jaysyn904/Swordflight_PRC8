void main()
{
 object oPC=GetPCSpeaker();
 object oSelf=OBJECT_SELF;
 object oBook=GetItemPossessedBy(oSelf,"cultbook001");
 int nXP=GetJournalQuestExperience("j_bborcA");

 ActionGiveItem(oBook,oPC);
 GiveXPToCreature(oPC,nXP/2);
 SetLocalInt(oSelf,"PCTALK",1);
 SetPlotFlag(oSelf,FALSE);
}
