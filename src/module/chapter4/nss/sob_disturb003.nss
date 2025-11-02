void main()
{
 object oPC=GetLastDisturbed();
 object oItem=GetInventoryDisturbItem();
 string sTag=GetTag(oItem);
 int nDist=GetInventoryDisturbType();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nAsc=GetAssociateType(oPC);
 object oLight=GetNearestObjectByTag("pl_shaftpurple101");

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 if (nDist==INVENTORY_DISTURB_TYPE_REMOVED && sTag=="xparcbook010" && nDone==FALSE)
  {
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
   SendMessageToPC(oPC,"You have found a significant item of magical power.");
   GiveXPToCreature(oPC,100);
   DestroyObject(oLight,2.0);
   DestroyObject(OBJECT_SELF,1.0);
  }
}
