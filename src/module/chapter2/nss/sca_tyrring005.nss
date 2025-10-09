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
 IPSafeAddItemProperty(oRing,ItemPropertyBonusSavingThrowVsX(IP_CONST_SAVEVS_UNIVERSAL,2),0.0,X2_IP_ADDPROP_POLICY_REPLACE_EXISTING);
}
