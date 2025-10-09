#include "x2_inc_itemprop"

int CheckWeapons(object oPC)
{
 int nSlot;

 object oItem=GetFirstItemInInventory(oPC);
 int nType=GetBaseItemType(oItem);
 int nWeapon=0;

 while(oItem != OBJECT_INVALID)
  {
   if(IPGetIsMeleeWeapon(oItem) || IPGetIsRangedWeapon(oItem)
      || nType==BASE_ITEM_SHURIKEN || nType==BASE_ITEM_THROWINGAXE || nType==BASE_ITEM_DART)
    {
     nWeapon=nWeapon+1;
    }

   oItem=GetNextItemInInventory(oPC);
   nType=GetBaseItemType(oItem);
  }

 for(nSlot=INVENTORY_SLOT_HEAD; nSlot <= INVENTORY_SLOT_BOLTS; nSlot++)
  {
   oItem=GetItemInSlot(nSlot,oPC);

   if(IPGetIsMeleeWeapon(oItem) || IPGetIsRangedWeapon(oItem)
      || nType==BASE_ITEM_SHURIKEN || nType==BASE_ITEM_THROWINGAXE || nType==BASE_ITEM_DART)
    {
     nWeapon=nWeapon+1;
    }
  }

 return nWeapon;
}

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nWPCount=CheckWeapons(oPC);

 if (nWPCount > 0)
  return TRUE;

 return FALSE;
}
