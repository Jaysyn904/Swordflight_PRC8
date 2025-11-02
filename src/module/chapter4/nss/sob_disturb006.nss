void main()
{
 object oPC=GetLastDisturbed();
 object oItem=GetInventoryDisturbItem();
 string sTag=GetTag(oItem);
 int nDist=GetInventoryDisturbType();
 int nDoneA=GetLocalInt(OBJECT_SELF,"ONCEDONE2");
 int nDoneB=GetLocalInt(OBJECT_SELF,"ONCEDONE3");
 //int nDoneB=GetLocalInt(OBJECT_SELF,"ONCEDONE2");
 int nAsc=GetAssociateType(oPC);
 int nXPA=GetJournalQuestExperience("j_beholderband");

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 if (nDist==INVENTORY_DISTURB_TYPE_REMOVED && sTag=="beholdband002" && nDoneA==FALSE)
  {
   if (GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_beholderband")==3)
     AddJournalQuestEntry("j_beholderband",4,oPC);

   if (GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_beholderband")==2)
     AddJournalQuestEntry("j_beholderband",3,oPC);

   else
    AddJournalQuestEntry("j_beholderband",2,oPC);

    SendMessageToPC(oPC,"You have recovered one of the three pieces of Maghaurezh's Beholder Band.");
    GiveXPToCreature(oPC,nXPA/3);
    SetLocalInt(OBJECT_SELF,"ONCEDONE2",TRUE);
   }

  if (nDist==INVENTORY_DISTURB_TYPE_REMOVED && sTag=="kuokey001" && nDoneB==FALSE)
   {
    AddJournalQuestEntry("j_kuokey",1,oPC);
    GiveXPToCreature(oPC,GetJournalQuestExperience("j_kuokey")/2);
    SetLocalInt(OBJECT_SELF,"ONCEDONE3",TRUE);
   }
}
