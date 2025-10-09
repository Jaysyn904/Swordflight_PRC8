void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_tyrring");
 object oSelf=OBJECT_SELF;
 string sTag=GetTag(oSelf);
 object oRing;

 if (sTag=="ferazha001")
  {
   oRing=GetItemPossessedBy(oSelf,"tyrring002");
  }

 else
  {
   oRing=GetItemPossessedBy(oSelf,"tyrring001");
  }

 ActionGiveItem(oRing,oPC);
 GiveXPToCreature(oPC,nXP);
}
