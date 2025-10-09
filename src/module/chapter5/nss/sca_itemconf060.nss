#include "x2_inc_itemprop"

void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"tarshalring001"); //GetLocalObject(oPC,"CONFIGITEM");
 string sID=GetResRef(oItem);
 int nCount=GetLocalInt(oItem,"TARSHCOUNT");
 effect eVis=EffectVisualEffect(VFX_IMP_HOLY_AID);

 IPSafeAddItemProperty(oItem,ItemPropertyAbilityBonus(IP_CONST_ABILITY_STR,2),0.0,X2_IP_ADDPROP_POLICY_REPLACE_EXISTING);
 IPSafeAddItemProperty(oItem,ItemPropertyAbilityBonus(IP_CONST_ABILITY_DEX,2),0.0,X2_IP_ADDPROP_POLICY_REPLACE_EXISTING);
 IPSafeAddItemProperty(oItem,ItemPropertyAbilityBonus(IP_CONST_ABILITY_CON,2),0.0,X2_IP_ADDPROP_POLICY_REPLACE_EXISTING);
 SetLocalInt(oItem,"TARSHPHYSDONE",TRUE);
 SetLocalInt(oItem,"TARSHCOUNT",nCount+1);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);

 if (nCount < 1)
  {
   SetName(oItem,"Tarshal's Ring.");
   SetDescription(oItem,"This ring has an inscription on it indicating that it belonged to the famous adventurer Tarshal Darokun. It initially appeared to be purely decorative, but some dormant magical powers it had have now been activated.");
  }
}
