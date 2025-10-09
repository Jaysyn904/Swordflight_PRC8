//Adjust PC's alignment for arguably justifiable theft
void main()
{
 object oPC=GetLastDisturbed();
 int nType=GetInventoryDisturbType();
 object oItem=GetInventoryDisturbItem();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 //Not sure if this is actually necessary in this case
 if (GetAssociateType(oPC) != ASSOCIATE_TYPE_NONE)
  {
   oPC=GetMaster(oPC);
  }

 if (GetIsPC(oPC) && nType==INVENTORY_DISTURB_TYPE_REMOVED && GetTag(oItem)=="stlnlotus001"
     && nDone==FALSE)
  {
   AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
   FloatingTextStringOnCreature("You have stolen some contraband.",oPC);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
