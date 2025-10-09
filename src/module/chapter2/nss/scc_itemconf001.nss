int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,oPC);
 int nType=GetBaseItemType(oItem);

 if (!GetIsObjectValid(oItem))
  return TRUE;

 if (GetWeaponRanged(oItem))
  return TRUE;

 if (nType==BASE_ITEM_SHURIKEN || nType==BASE_ITEM_THROWINGAXE || nType==BASE_ITEM_DART)
  return TRUE;

 return FALSE;
}
