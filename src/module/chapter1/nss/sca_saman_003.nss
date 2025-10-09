void main()
{
 object oZar=GetObjectByTag("zarala001");

 AssignCommand(oZar,ActionEquipItem(GetItemPossessedBy(oZar,"zarbow001"),INVENTORY_SLOT_RIGHTHAND));
}
