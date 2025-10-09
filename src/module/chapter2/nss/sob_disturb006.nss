void main()
{
 object oPC=GetLastDisturbed();
 int nType=GetInventoryDisturbType();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oItem=GetInventoryDisturbItem();
 int nXP=GetJournalQuestExperience("j_underdockA");
 int nAsc=GetAssociateType(oPC);

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 if (GetIsPC(oPC) && nType==INVENTORY_DISTURB_TYPE_REMOVED && nDone==FALSE
     && GetTag(oItem)=="corpseid001")
  {
   SendMessageToPC(oPC,"You have found something of interest.");
   AddJournalQuestEntry("j_underdockA",1,oPC);
   GiveXPToCreature(oPC,nXP/4);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
