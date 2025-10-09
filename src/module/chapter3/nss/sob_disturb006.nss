void main()
{
 object oPC=GetLastDisturbed();
 int nType=GetInventoryDisturbType();
 object oArea=GetArea(OBJECT_SELF);
 int nAsc=GetAssociateType(oPC);
 object oItem=GetInventoryDisturbItem();
 string sID=GetTag(oItem);
 int nXP=GetJournalQuestExperience("j_celestial");

 if (GetLocalInt(OBJECT_SELF,"ONCEDONE")==TRUE)
  return;

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 if (GetIsPC(oPC) && nType==INVENTORY_DISTURB_TYPE_REMOVED && sID=="stlnclstrod001")
  {
   AddJournalQuestEntry("j_celestial",5,oPC);
   SendMessageToPC(oPC,"You have obtained the rod that is the goal of your quest.");
   GiveXPToCreature(oPC,nXP/3);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
