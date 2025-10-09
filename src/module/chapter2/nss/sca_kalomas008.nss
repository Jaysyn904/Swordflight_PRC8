#include "x2_inc_itemprop"

void main()
{
 object oSelf=OBJECT_SELF;
 object oZar=GetObjectByTag("zarala001");
 object oSword=GetItemPossessedBy(oSelf,"zefsword001");

 AssignCommand(oZar,PlaySound("vs_chant_ench_hf"));
 IPSafeAddItemProperty(oSword,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_ELECTRICAL,IP_CONST_DAMAGEBONUS_2d6),0.0,X2_IP_ADDPROP_POLICY_REPLACE_EXISTING,FALSE,TRUE);
}
