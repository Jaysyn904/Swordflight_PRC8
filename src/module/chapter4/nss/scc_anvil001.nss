#include "x2_inc_itemprop"

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,oPC);
 int nBonus=IPGetWeaponEnhancementBonus(oItem);
 int nGold=GetGold(oPC);
 int nUpgrade=GetLocalInt(OBJECT_SELF,"UPGRADE");

 if (nUpgrade > 10)
  return FALSE;

 if (nGold < 1875)
  return FALSE;

 if (nBonus < 4)
  return TRUE;

 return FALSE;
}
