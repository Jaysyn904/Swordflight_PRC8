#include "x2_inc_itemprop"

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemInSlot(INVENTORY_SLOT_LEFTHAND,oPC);
 int nPropA=GetItemHasItemProperty(oItem,ITEM_PROPERTY_BASE_ITEM_WEIGHT_REDUCTION);
 int nPropB=GetItemHasItemProperty(oItem,ITEM_PROPERTY_ARCANE_SPELL_FAILURE);
 int nGold=GetGold(oPC);
 int nUpgrade=GetLocalInt(OBJECT_SELF,"UPGRADE");

 if (nUpgrade > 10)
  return FALSE;

 if (nGold < 500)
  return FALSE;

 if (nPropA==TRUE)
  return FALSE;

 if (nPropB==TRUE)
  return FALSE;

 return TRUE;
}
