void TransferGear(object oHench, object oPC)
{
 object oItem;
 int nSlot;

 //remove equipped items and transfer
 for (nSlot=0; nSlot < NUM_INVENTORY_SLOTS; nSlot++)
  {
   oItem = GetItemInSlot(nSlot,oHench);

   if (GetIsObjectValid(oItem) && GetTag(oItem) != "hranarmor001" && GetTag(oItem) !="hranshield001" && GetTag(oItem) !="hransword001"
       && GetTag(oItem) != "gungarb001" && GetTag(oItem) != "bborcbelt001")
    {
     CopyItem(oItem,oPC);
     DestroyObject(oItem);
    }
  }

 //transfer remaining inventory
 oItem = GetFirstItemInInventory(oHench);

 while (GetIsObjectValid(oItem))
  {
   if (GetTag(oItem) != "hranarmor001" && GetTag(oItem) !="hranshield001" && GetTag(oItem) !="hransword001"
       && GetTag(oItem) != "gungarb001" && GetTag(oItem) != "bborcbelt001")
    {
     CopyItem(oItem,oPC);
     DestroyObject(oItem);
    }

   oItem=GetNextItemInInventory(oHench);
  }
}

void main()
{
 object oPC=GetPCSpeaker();
 object oGun=OBJECT_SELF;
 object oHran=GetObjectByTag("hrangarak001");

 if (GetTag(GetItemInSlot(INVENTORY_SLOT_CHEST,oGun)) != "gungarb001")
  {
   AssignCommand(oGun,ActionEquipItem(GetItemPossessedBy(oGun,"gungarb001"),INVENTORY_SLOT_CHEST));
  }

 if (GetTag(GetItemInSlot(INVENTORY_SLOT_CHEST,oHran)) != "hranarmor001")
  {
   AssignCommand(oGun,ActionEquipItem(GetItemPossessedBy(oGun,"hranarmor001"),INVENTORY_SLOT_CHEST));
  }

 TransferGear(oGun,oPC);
 TransferGear(oHran,oPC);
}
