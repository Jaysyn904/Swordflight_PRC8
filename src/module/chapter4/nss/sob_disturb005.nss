void main()
{
 object oPC=GetLastDisturbed();
 object oItem=GetInventoryDisturbItem();
 string sTag=GetTag(oItem);
 int nDist=GetInventoryDisturbType();
 int nDoneA=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nDoneB=GetLocalInt(OBJECT_SELF,"ONCEDONE2");
 int nAsc=GetAssociateType(oPC);
 int nXPA=GetJournalQuestExperience("j_beholderband");
 int nXPB=GetJournalQuestExperience("j_gnomearm");

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 if (nDist==INVENTORY_DISTURB_TYPE_REMOVED && sTag=="beholdband001" && nDoneA==FALSE)
  {
   if (GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_beholderband")==3)
     AddJournalQuestEntry("j_beholderband",4,oPC);

   if (GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_beholderband")==2)
     AddJournalQuestEntry("j_beholderband",3,oPC);

   else
    AddJournalQuestEntry("j_beholderband",2,oPC);

    SendMessageToPC(oPC,"You have recovered one of the three pieces of Maghaurezh's Beholder Band.");
    GiveXPToCreature(oPC,nXPA/3);
    SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
   }

 if (nDist==INVENTORY_DISTURB_TYPE_REMOVED && sTag=="schnabarm001" && nDoneB==FALSE)
  {
   if (GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_gnomearm")==1)
     AddJournalQuestEntry("j_gnomearm",2,oPC);

   SendMessageToPC(oPC,"You have found Schnabar's petrified arm.");
   GiveXPToCreature(oPC,nXPB/3);
   SetLocalInt(OBJECT_SELF,"ONCEDONE2",TRUE);
  }
}
