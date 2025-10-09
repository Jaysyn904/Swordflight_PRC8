void main()
{
 object oHelm=GetItemInSlot(INVENTORY_SLOT_HEAD,OBJECT_SELF);

 SetPortraitResRef(OBJECT_SELF,"po_nathyrra_");
 ActionUnequipItem(oHelm);
}
