int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemInSlot(INVENTORY_SLOT_LEFTHAND,oPC);
 int nItem=GetBaseItemType(oItem);

 if (!GetIsObjectValid(oItem))
  return FALSE;

 if (nItem==BASE_ITEM_TOWERSHIELD || nItem==BASE_ITEM_LARGESHIELD || nItem==BASE_ITEM_SMALLSHIELD)
  return TRUE;

 return FALSE;
}
