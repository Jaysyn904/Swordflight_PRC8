void main()
{
 object oPC=GetLastDisturbed();
 int nType=GetInventoryDisturbType();
 //object oArea=GetArea(OBJECT_SELF);
 object oArea=GetObjectByTag("ar_zazspur004");
 int nStolen=GetLocalInt(oArea,"STUFFSTOLEN");
 int nAsc=GetAssociateType(oPC);
 object oItem;

 if (nStolen==TRUE)
  return;

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 oItem=GetInventoryDisturbItem();

 if (GetIsPC(oPC) && nType==INVENTORY_DISTURB_TYPE_REMOVED && GetLocalInt(oItem,"NEW")==FALSE)
  {
   SetLocalInt(oArea,"STUFFSTOLEN",nStolen+1);
  }

 else if (GetIsPC(oPC) && nType==INVENTORY_DISTURB_TYPE_ADDED)
  {
   SetLocalInt(oItem,"NEW",TRUE);
  }
}
