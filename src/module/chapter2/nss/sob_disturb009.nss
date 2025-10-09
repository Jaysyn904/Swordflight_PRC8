void main()
{
 object oPC=GetLastDisturbed();
 int nType=GetInventoryDisturbType();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nXP=GetJournalQuestExperience("j_seed");
 int nAsc=GetAssociateType(oPC);
 object oItem;
 int nJournal;

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 oItem=GetInventoryDisturbItem();
 nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_seed");

 if (GetIsPC(oPC) && nType==INVENTORY_DISTURB_TYPE_REMOVED && nDone==FALSE
     && GetTag(oItem)=="desertseed001")
  {
   AddJournalQuestEntry("j_seed",3,oPC);
   SendMessageToPC(oPC,"You have found the seeds of a desert plant that Elcalden Kamas desires to obtain.");
   GiveXPToCreature(oPC,nXP/2);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
