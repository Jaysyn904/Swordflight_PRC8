void main()
{
 object oPC=GetLastDisturbed();
 object oItem=GetInventoryDisturbItem();
 string sTag=GetTag(oItem);
 int nDist=GetInventoryDisturbType();
 int nAsc=GetAssociateType(oPC);
 //int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_ghostread");

 if (nDist==INVENTORY_DISTURB_TYPE_REMOVED && sTag=="bgbook001" && nQuest==1)
  {
    AddJournalQuestEntry("j_ghostread",2,oPC);
    SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
