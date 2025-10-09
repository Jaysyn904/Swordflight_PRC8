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
 object oRing=GetItemPossessedBy(oPC,"pdkring001");
 effect eVis=EffectVisualEffect(VFX_IMP_HOLY_AID);

 if (ReturnACBonus(oRing)==4)
  IPSafeAddItemProperty(oRing,ItemPropertyACBonus(5));

 if (ReturnSaveBonus(oRing)==4)
  IPSafeAddItemProperty(oRing,ItemPropertyBonusSavingThrowVsX(IP_CONST_SAVEVS_UNIVERSAL,5));

 if (IPGetItemHasProperty(oRing,ItemPropertyAbilityBonus(IP_CONST_ABILITY_STR,4),DURATION_TYPE_PERMANENT))
       IPSafeAddItemProperty(oRing,ItemPropertyAbilityBonus(IP_CONST_ABILITY_STR,5));

 if (IPGetItemHasProperty(oRing,ItemPropertyAbilityBonus(IP_CONST_ABILITY_CON,4),DURATION_TYPE_PERMANENT))
       IPSafeAddItemProperty(oRing,ItemPropertyAbilityBonus(IP_CONST_ABILITY_CON,5));

 if (IPGetItemHasProperty(oRing,ItemPropertyAbilityBonus(IP_CONST_ABILITY_DEX,4),DURATION_TYPE_PERMANENT))
       IPSafeAddItemProperty(oRing,ItemPropertyAbilityBonus(IP_CONST_ABILITY_DEX,5));

 if (IPGetItemHasProperty(oRing,ItemPropertyAbilityBonus(IP_CONST_ABILITY_INT,4),DURATION_TYPE_PERMANENT))
       IPSafeAddItemProperty(oRing,ItemPropertyAbilityBonus(IP_CONST_ABILITY_INT,5));

 if (IPGetItemHasProperty(oRing,ItemPropertyAbilityBonus(IP_CONST_ABILITY_WIS,4),DURATION_TYPE_PERMANENT))
       IPSafeAddItemProperty(oRing,ItemPropertyAbilityBonus(IP_CONST_ABILITY_WIS,5));

 if (IPGetItemHasProperty(oRing,ItemPropertyAbilityBonus(IP_CONST_ABILITY_CHA,4),DURATION_TYPE_PERMANENT))
       IPSafeAddItemProperty(oRing,ItemPropertyAbilityBonus(IP_CONST_ABILITY_CHA,5));

 if (IPGetItemHasProperty(oRing,ItemPropertyCastSpell(IP_CONST_CASTSPELL_GREATER_RESTORATION_13,IP_CONST_CASTSPELL_NUMUSES_1_USE_PER_DAY),DURATION_TYPE_PERMANENT))
      IPSafeAddItemProperty(oRing,ItemPropertyCastSpell(IP_CONST_CASTSPELL_GREATER_RESTORATION_13,IP_CONST_CASTSPELL_NUMUSES_2_USES_PER_DAY));

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 SendMessageToPC(oPC,"The powers of your ring have been enhanced.");
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
