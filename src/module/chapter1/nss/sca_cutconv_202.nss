void main()
{
 object oPC=GetPCSpeaker();
 object oZar=GetObjectByTag("zarala001");

 SetLocalInt(GetModule(),"ZARALA",0);
 //SetLocalInt(GetModule(),"ZARPLOT",4);
 SetPlotFlag(oZar,TRUE);
 RemoveHenchman(oPC,oZar);

 if (GetTag(GetItemInSlot(INVENTORY_SLOT_CHEST,oZar)) != "zararm001")
  {
   AssignCommand(oZar,ActionEquipItem(GetItemPossessedBy(oZar,"zararm001"),INVENTORY_SLOT_CHEST));
  }

 if (GetTag(GetItemInSlot(INVENTORY_SLOT_CLOAK,oZar)) != "zarcloak001")
  {
   AssignCommand(oZar,ActionEquipItem(GetItemPossessedBy(oZar,"zarcloak001"),INVENTORY_SLOT_CLOAK));
  }

 AssignCommand(oZar,ActionUnequipItem(GetItemInSlot(INVENTORY_SLOT_ARMS,oZar)));
 AssignCommand(oZar,ActionUnequipItem(GetItemInSlot(INVENTORY_SLOT_ARROWS,oZar)));
 AssignCommand(oZar,ActionUnequipItem(GetItemInSlot(INVENTORY_SLOT_BELT,oZar)));
 AssignCommand(oZar,ActionUnequipItem(GetItemInSlot(INVENTORY_SLOT_BOLTS,oZar)));
 AssignCommand(oZar,ActionUnequipItem(GetItemInSlot(INVENTORY_SLOT_BOOTS,oZar)));
 AssignCommand(oZar,ActionUnequipItem(GetItemInSlot(INVENTORY_SLOT_BULLETS,oZar)));
 AssignCommand(oZar,ActionUnequipItem(GetItemInSlot(INVENTORY_SLOT_HEAD,oZar)));
 AssignCommand(oZar,ActionUnequipItem(GetItemInSlot(INVENTORY_SLOT_LEFTHAND,oZar)));
 AssignCommand(oZar,ActionUnequipItem(GetItemInSlot(INVENTORY_SLOT_LEFTRING,oZar)));
 AssignCommand(oZar,ActionUnequipItem(GetItemInSlot(INVENTORY_SLOT_NECK,oZar)));
 AssignCommand(oZar,ActionUnequipItem(GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,oZar)));
 AssignCommand(oZar,ActionUnequipItem(GetItemInSlot(INVENTORY_SLOT_RIGHTRING,oZar)));

}
