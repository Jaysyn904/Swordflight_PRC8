#include "x2_inc_itemprop"

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oWeapon=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,oPC);
 int nType=GetBaseItemType(oWeapon);

 if (nType==BASE_ITEM_GREATSWORD)
  return TRUE;

 return FALSE;
}
