#include "x2_inc_ws_smith"

//Altered version of ReturnAttackBonus function from "x2_inc_ws_smith" that should return AC Bonus instead.
int ReturnACBonus(object oItem)
{
    itemproperty ipFirst = GetFirstItemProperty(oItem);
    int nBonus = 0;
    while (GetIsItemPropertyValid(ipFirst) == TRUE)
    {
        if (GetItemPropertyType(ipFirst) == ITEM_PROPERTY_AC_BONUS)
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

//Altered version of ReturnAttackBonus function from "x2_inc_ws_smith" that should return Save Bonus instead.
int ReturnSaveBonus(object oItem)
{
    itemproperty ipFirst = GetFirstItemProperty(oItem);
    int nBonus = 0;
    while (GetIsItemPropertyValid(ipFirst) == TRUE)
    {
        if (GetItemPropertyType(ipFirst) == ITEM_PROPERTY_SAVING_THROW_BONUS)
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

void main()
{
 object oPC=GetPCSpeaker();
 object oRing=GetItemPossessedBy(oPC,"tyrring001");
 object oStain=GetObjectByTag("pl_altarstain101");
 effect eVis=EffectVisualEffect(VFX_IMP_HOLY_AID);

 GiveXPToCreature(oPC,200);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);

 if (GetIsObjectValid(oRing))
  {
   if (ReturnACBonus(oRing) > 1)
    IPSafeAddItemProperty(oRing,ItemPropertyACBonus(5));

   else if (ReturnSaveBonus(oRing) > 1)
    IPSafeAddItemProperty(oRing,ItemPropertyBonusSavingThrowVsX(IP_CONST_SAVEVS_UNIVERSAL,5));

   if (IPGetItemHasProperty(oRing,ItemPropertyAbilityBonus(IP_CONST_ABILITY_STR,2),DURATION_TYPE_PERMANENT)
       || IPGetItemHasProperty(oRing,ItemPropertyAbilityBonus(IP_CONST_ABILITY_STR,3),DURATION_TYPE_PERMANENT)
       || IPGetItemHasProperty(oRing,ItemPropertyAbilityBonus(IP_CONST_ABILITY_STR,4),DURATION_TYPE_PERMANENT))
    IPSafeAddItemProperty(oRing,ItemPropertyAbilityBonus(IP_CONST_ABILITY_STR,5));

   else if (IPGetItemHasProperty(oRing,ItemPropertyAbilityBonus(IP_CONST_ABILITY_WIS,2),DURATION_TYPE_PERMANENT)
            || IPGetItemHasProperty(oRing,ItemPropertyAbilityBonus(IP_CONST_ABILITY_WIS,3),DURATION_TYPE_PERMANENT)
            || IPGetItemHasProperty(oRing,ItemPropertyAbilityBonus(IP_CONST_ABILITY_WIS,4),DURATION_TYPE_PERMANENT))
    IPSafeAddItemProperty(oRing,ItemPropertyAbilityBonus(IP_CONST_ABILITY_WIS,5));

   else if (IPGetItemHasProperty(oRing,ItemPropertyAbilityBonus(IP_CONST_ABILITY_CHA,2),DURATION_TYPE_PERMANENT)
            || IPGetItemHasProperty(oRing,ItemPropertyAbilityBonus(IP_CONST_ABILITY_CHA,3),DURATION_TYPE_PERMANENT)
            || IPGetItemHasProperty(oRing,ItemPropertyAbilityBonus(IP_CONST_ABILITY_CHA,4),DURATION_TYPE_PERMANENT))
    IPSafeAddItemProperty(oRing,ItemPropertyAbilityBonus(IP_CONST_ABILITY_CHA,5));

   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
  }
}
