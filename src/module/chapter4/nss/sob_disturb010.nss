void main()
{
 object oPC=GetLastDisturbed();
 int nAsc=GetAssociateType(oPC);
 object oItem=GetInventoryDisturbItem();
 string sTag=GetTag(oItem);
 int nDist=GetInventoryDisturbType();
 int nXP=GetJournalQuestExperience("j_holysymbola");

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 if (nDist==INVENTORY_DISTURB_TYPE_REMOVED && sTag=="plotsymbol001" && GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_holysymbola")==1)
  {
   AddJournalQuestEntry("j_holysymbola",2,oPC);
   GiveXPToCreature(oPC,nXP/2);
  }

 if (nDist==INVENTORY_DISTURB_TYPE_REMOVED && sTag=="plotsymbol002" && GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_holysymbolb")==1)
  {
   AddJournalQuestEntry("j_holysymbolb",2,oPC);
   GiveXPToCreature(oPC,nXP/2);
  }
}
