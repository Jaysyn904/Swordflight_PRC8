void main()
{
 object oPC=GetPCSpeaker();
 object oBrena=GetObjectByTag("broadfoot002");
 object oSword=GetItemPossessedBy(oBrena,"brfootsword002");
 object oDagger=GetItemPossessedBy(oBrena,"brfootsword003");
 object oAmulet=GetItemPossessedBy(oBrena,"toughamulet101");
 object oRing=GetItemPossessedBy(oBrena,"royalwillring101");
 object oBelt=GetItemPossessedBy(oBrena,"toughbelt101");
 object oCloak=GetItemPossessedBy(oBrena,"brfootcloak001");

 AssignCommand(oBrena,ClearAllActions());
 AssignCommand(oBrena,ActionEquipItem(oSword,INVENTORY_SLOT_RIGHTHAND));
 AssignCommand(oBrena,ActionEquipItem(oDagger,INVENTORY_SLOT_LEFTHAND));
 AssignCommand(oBrena,ActionEquipItem(oAmulet,INVENTORY_SLOT_NECK));
 AssignCommand(oBrena,ActionEquipItem(oRing,INVENTORY_SLOT_LEFTRING));
 AssignCommand(oBrena,ActionEquipItem(oBelt,INVENTORY_SLOT_BELT));
 AssignCommand(oBrena,ActionEquipItem(oCloak,INVENTORY_SLOT_CLOAK));
 OpenInventory(oBrena,oPC);
}
