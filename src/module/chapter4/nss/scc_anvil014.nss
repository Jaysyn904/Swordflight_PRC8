#include "x2_inc_itemprop"

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemInSlot(INVENTORY_SLOT_LEFTHAND,oPC);
 int nPropA=GetItemHasItemProperty(oItem,ITEM_PROPERTY_BASE_ITEM_WEIGHT_REDUCTION);
 int nPropB=GetItemHasItemProperty(oItem,ITEM_PROPERTY_ARCANE_SPELL_FAILURE);
 int nPropC=GetItemHasItemProperty(oItem,ITEM_PROPERTY_SKILL_BONUS);
 //int nGold=GetGold(oPC);
 int nUpgrade=GetLocalInt(OBJECT_SELF,"UPGRADE");

 if (nUpgrade > 6)
  return FALSE;

 //if (nGold < 1250)
  //return FALSE;

 if (nPropA==TRUE && nPropB==TRUE && nPropC==TRUE)
  return FALSE;

 return TRUE;
}
