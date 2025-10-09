void main()
{
 object oPC=GetFirstPC();
 object oItem=GetFirstItemInInventory(oPC);
 object oBelt=GetItemInSlot(INVENTORY_SLOT_BELT,oPC);

 if (GetTag(oBelt)=="ucraftbelt001")
  DestroyObject(oBelt);

 while (GetIsObjectValid(oItem))
  {
   if (GetTag(oItem)=="ucraftbelt001")
    DestroyObject(oItem);

   oItem=GetNextItemInInventory(oItem);
  }
}
