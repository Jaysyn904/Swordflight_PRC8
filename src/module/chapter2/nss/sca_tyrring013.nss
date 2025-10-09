#include "x2_inc_itemprop"

void main()
{
 object oSelf=OBJECT_SELF;
 object oRing;
 string sTag=GetTag(oSelf);
 effect eVis=EffectVisualEffect(VFX_IMP_HOLY_AID);

 if (sTag=="ferazha001")
  {
   oRing=GetItemPossessedBy(oSelf,"tyrring002");
  }

 else
  {
   oRing=GetItemPossessedBy(oSelf,"tyrring001");
  }

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSelf);
 IPSafeAddItemProperty(oRing,ItemPropertyCastSpell(IP_CONST_CASTSPELL_NEGATIVE_ENERGY_PROTECTION_15,IP_CONST_CASTSPELL_NUMUSES_1_USE_PER_DAY),0.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
 IPSafeAddItemProperty(oRing,ItemPropertyCastSpell(IP_CONST_CASTSPELL_NEGATIVE_ENERGY_BURST_5,IP_CONST_CASTSPELL_NUMUSES_1_USE_PER_DAY),0.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
}
