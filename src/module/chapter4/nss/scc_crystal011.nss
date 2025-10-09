#include "x2_inc_itemprop"

//Altered version of ReturnAttackBonus function from "x2_inc_ws_smith" that should return Ability Bonus instead.
int ReturnAbilityBonus(object oItem)
{
    itemproperty ipFirst = GetFirstItemProperty(oItem);
    int nBonus = 0;
    while (GetIsItemPropertyValid(ipFirst) == TRUE)
    {
        if (GetItemPropertyType(ipFirst) == ITEM_PROPERTY_ABILITY_BONUS)
        {
            int nSubType = GetItemPropertyCostTableValue(ipFirst);
            //SpeakString("Found a bonus! SubType = " + IntToString(nSubType));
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
 object oRing=GetItemPossessedBy(oPC,"arcring001");
 int nBonus=ReturnAbilityBonus(oRing);

 if (!GetIsObjectValid(oRing))
  return FALSE;

 if (nBonus < 1)
  return TRUE;

 return FALSE;
}
