#include "x2_inc_itemprop"

void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetLocalObject(oPC,"CONFIGITEM");
 string sID=GetResRef(oItem);
 string sDes="Employing armor and shields of the heaviest type can make one almost untouchable by physical attack, but is less effective in protecting against elemental damage from magical sources. These shields, popular among mage-killers and dragon-slayers, have been enchanted to compensate for this vulnerability, providing temporary protection against elemental attack. In addition, they can also be configured to provide a certain amount of permanent immunity to an element of the user's choice.";
 effect eVis=EffectVisualEffect(VFX_COM_HIT_ELECTRICAL);

 if (!GetIsObjectValid(oItem))
  {
   SpeakString("You must keep the shield in your possession while configuring it.");
  }

 if (sID=="elementshield003")
  {
   IPRemoveMatchingItemProperties(oItem,GetItemPropertyType(ItemPropertyDamageImmunity(IP_CONST_DAMAGETYPE_FIRE,IP_CONST_DAMAGEIMMUNITY_50_PERCENT)),DURATION_TYPE_PERMANENT);
   IPSafeAddItemProperty(oItem,ItemPropertyDamageImmunity(IP_CONST_DAMAGETYPE_ACID,IP_CONST_DAMAGEIMMUNITY_25_PERCENT),0.0,X2_IP_ADDPROP_POLICY_REPLACE_EXISTING);
   IPSafeAddItemProperty(oItem,ItemPropertyDamageImmunity(IP_CONST_DAMAGETYPE_COLD,IP_CONST_DAMAGEIMMUNITY_25_PERCENT),0.0,X2_IP_ADDPROP_POLICY_REPLACE_EXISTING);
   IPSafeAddItemProperty(oItem,ItemPropertyDamageImmunity(IP_CONST_DAMAGETYPE_ELECTRICAL,IP_CONST_DAMAGEIMMUNITY_75_PERCENT),0.0,X2_IP_ADDPROP_POLICY_REPLACE_EXISTING);
   IPSafeAddItemProperty(oItem,ItemPropertyDamageImmunity(IP_CONST_DAMAGETYPE_FIRE,IP_CONST_DAMAGEIMMUNITY_25_PERCENT),0.0,X2_IP_ADDPROP_POLICY_REPLACE_EXISTING);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
  }

 else if (sID=="elementshield002")
  {
   IPRemoveMatchingItemProperties(oItem,GetItemPropertyType(ItemPropertyDamageImmunity(IP_CONST_DAMAGETYPE_FIRE,IP_CONST_DAMAGEIMMUNITY_50_PERCENT)),DURATION_TYPE_PERMANENT);
   IPSafeAddItemProperty(oItem,ItemPropertyDamageImmunity(IP_CONST_DAMAGETYPE_ACID,IP_CONST_DAMAGEIMMUNITY_10_PERCENT),0.0,X2_IP_ADDPROP_POLICY_REPLACE_EXISTING);
   IPSafeAddItemProperty(oItem,ItemPropertyDamageImmunity(IP_CONST_DAMAGETYPE_COLD,IP_CONST_DAMAGEIMMUNITY_10_PERCENT),0.0,X2_IP_ADDPROP_POLICY_REPLACE_EXISTING);
   IPSafeAddItemProperty(oItem,ItemPropertyDamageImmunity(IP_CONST_DAMAGETYPE_ELECTRICAL,IP_CONST_DAMAGEIMMUNITY_50_PERCENT),0.0,X2_IP_ADDPROP_POLICY_REPLACE_EXISTING);
   IPSafeAddItemProperty(oItem,ItemPropertyDamageImmunity(IP_CONST_DAMAGETYPE_FIRE,IP_CONST_DAMAGEIMMUNITY_10_PERCENT),0.0,X2_IP_ADDPROP_POLICY_REPLACE_EXISTING);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
  }

 else
  {
   IPRemoveMatchingItemProperties(oItem,GetItemPropertyType(ItemPropertyDamageImmunity(IP_CONST_DAMAGETYPE_FIRE,IP_CONST_DAMAGEIMMUNITY_50_PERCENT)),DURATION_TYPE_PERMANENT);
   IPSafeAddItemProperty(oItem,ItemPropertyDamageImmunity(IP_CONST_DAMAGETYPE_ACID,IP_CONST_DAMAGEIMMUNITY_5_PERCENT),0.0,X2_IP_ADDPROP_POLICY_REPLACE_EXISTING);
   IPSafeAddItemProperty(oItem,ItemPropertyDamageImmunity(IP_CONST_DAMAGETYPE_COLD,IP_CONST_DAMAGEIMMUNITY_5_PERCENT),0.0,X2_IP_ADDPROP_POLICY_REPLACE_EXISTING);
   IPSafeAddItemProperty(oItem,ItemPropertyDamageImmunity(IP_CONST_DAMAGETYPE_ELECTRICAL,IP_CONST_DAMAGEIMMUNITY_50_PERCENT),0.0,X2_IP_ADDPROP_POLICY_REPLACE_EXISTING);
   IPSafeAddItemProperty(oItem,ItemPropertyDamageImmunity(IP_CONST_DAMAGETYPE_FIRE,IP_CONST_DAMAGEIMMUNITY_5_PERCENT),0.0,X2_IP_ADDPROP_POLICY_REPLACE_EXISTING);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
  }
}
