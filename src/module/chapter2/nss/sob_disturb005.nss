void main()
{
 object oPC=GetLastDisturbed();
 int nType=GetInventoryDisturbType();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oItem=GetInventoryDisturbItem();
 int nXP=GetJournalQuestExperience("j_undersea");
 int nAsc=GetAssociateType(oPC);

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 if (GetIsPC(oPC) && nType==INVENTORY_DISTURB_TYPE_REMOVED && nDone==FALSE
     && GetTag(oItem)=="tablet001")
  {
   SendMessageToPC(oPC,"This tablet should be sufficient for Captain Sarakan's purposes.");
   AddJournalQuestEntry("j_undersea",4,oPC);
   GiveXPToCreature(oPC,nXP/2);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
