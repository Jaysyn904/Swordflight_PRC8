void main()
{
 object oPC=GetLastDisturbed();
 int nType=GetInventoryDisturbType();
 object oItem=GetInventoryDisturbItem();

 if (nType==INVENTORY_DISTURB_TYPE_REMOVED && GetTag(oItem)=="orckey001")
  AssignCommand(oPC,SpeakString("This key could be important."));
}
