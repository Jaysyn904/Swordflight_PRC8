void main()
{
 object oPC=GetLastDisturbed();
 int nType=GetInventoryDisturbType();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nXP=GetJournalQuestExperience("j_tyrring");
 int nAsc=GetAssociateType(oPC);
 object oItem;
 int nJournal;

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 oItem=GetInventoryDisturbItem();
 nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_tyrring");

 if (GetIsPC(oPC) && nType==INVENTORY_DISTURB_TYPE_REMOVED && nDone==FALSE
     && GetTag(oItem)=="tyrringpiece003")
  {
   SendMessageToPC(oPC,"You have found the third and final fragment of the Ring of Tyr.");
   GiveXPToCreature(oPC,nXP/4);

   if (nJournal==6)
    {
     AddJournalQuestEntry("j_tyrring",8,oPC);
    }

   else
    {
     AddJournalQuestEntry("j_tyrring",7,oPC);
    }

   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
