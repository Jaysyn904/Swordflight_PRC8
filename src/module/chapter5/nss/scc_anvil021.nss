#include "x2_inc_itemprop"

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemInSlot(INVENTORY_SLOT_LEFTHAND,oPC);
 itemproperty ipResA=ItemPropertyDamageResistance(IP_CONST_DAMAGETYPE_ELECTRICAL,IP_CONST_DAMAGERESIST_10);
 int nPropA=IPGetItemHasProperty(oItem,ipResA,DURATION_TYPE_PERMANENT);
 //int nProp=GetItemHasItemProperty(oItem,ITEM_PROPERTY_DAMAGE_RESISTANCE);
 //int nGold=GetGold(oPC);
 int nUpgrade=GetLocalInt(OBJECT_SELF,"UPGRADE");
 int nProp=0;
 itemproperty ipA=GetFirstItemProperty(oItem);

 while (GetIsItemPropertyValid(ipA)==TRUE)
  {
   if (GetItemPropertyType(ipA)==ITEM_PROPERTY_DAMAGE_RESISTANCE)
    {
     nProp=nProp+1;
    }
   ipA=GetNextItemProperty(oItem);
  }

 if (nUpgrade > 6)
  return FALSE;

//if (nGold < 1250)
  //return FALSE;

 if (nProp >= 2)
  return FALSE;

 if (nPropA==TRUE)
  return FALSE;

 return TRUE;
}
