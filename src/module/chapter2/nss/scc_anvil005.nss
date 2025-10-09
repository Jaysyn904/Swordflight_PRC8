#include "x2_inc_itemprop"

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,oPC);
 itemproperty itShape=ItemPropertyEnhancementBonusVsRace(IP_CONST_RACIALTYPE_SHAPECHANGER,3);
 int nProp=IPGetItemHasProperty(oItem,itShape,DURATION_TYPE_PERMANENT);
 int nBonus=IPGetWeaponEnhancementBonus(oItem,ITEM_PROPERTY_ENHANCEMENT_BONUS_VS_RACIAL_GROUP);
 int nGold=GetGold(oPC);
 int nUpgrade=GetLocalInt(OBJECT_SELF,"UPGRADE");

 if (nUpgrade > 10)
  return FALSE;

 if (nGold < 1000)
  return FALSE;

 if (nProp==FALSE)
  return TRUE;

 if (nBonus < 3)
  return TRUE;

 return FALSE;
}
