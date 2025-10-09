#include "x2_inc_itemprop"

//Altered version of ReturnAttackBonus function from "x2_inc_ws_smith" that should return Mighty Bonus instead.
int ReturnMightyBonus(object oItem)
{
    itemproperty ipFirst = GetFirstItemProperty(oItem);
    int nBonus = 0;
    while (GetIsItemPropertyValid(ipFirst) == TRUE)
    {
        if (GetItemPropertyType(ipFirst) == ITEM_PROPERTY_MIGHTY)
        {
            int nSubType = GetItemPropertyCostTableValue(ipFirst);
            //SpeakString("Found an attack bonus! SubType = " + IntToString(nSubType));
            nBonus = nBonus + (nSubType);
            return nBonus; // * Quick exit. Got what I need
        }
        ipFirst = GetNextItemProperty(oItem);
    }
    //SpeakString("Attack Bonus = " + IntToString(nBonus));
    return nBonus;
}

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,oPC);
 /*This isn't working right so try custom function instead.
 itemproperty itMight=ItemPropertyMaxRangeStrengthMod(2);
 int nProp=IPGetItemHasProperty(oItem,itMight,DURATION_TYPE_PERMANENT);*/
 int nMight=ReturnMightyBonus(oItem);
 //int nGold=GetGold(oPC);
 int nUpgrade=GetLocalInt(OBJECT_SELF,"UPGRADE");

 if (nUpgrade > 6)
  return FALSE;

 //if (nGold < 1250)
 //return FALSE;

 if (nMight < 7)
  return TRUE;

 return FALSE;
}
