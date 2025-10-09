//#include "x2_inc_itemprop"

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,oPC);
 int nCrit=GetItemHasItemProperty(oItem,ITEM_PROPERTY_MASSIVE_CRITICALS);
 //int nType=IPGetIsBludgeoningWeapon(oItem);
 //int nGold=GetGold(oPC);
 int nUpgrade=GetLocalInt(OBJECT_SELF,"UPGRADE");

 if (nUpgrade > 6)
  return FALSE;

 //if (nGold < 1250)
  //return FALSE;

 //if (nType==FALSE)
  //return FALSE;

 if (nCrit==FALSE)
  return TRUE;

 return FALSE;
}
