//Script for effects of using "Halfbreed's Rune of Speed"

#include "x2_inc_switches"
#include "x2_inc_itemprop"
#include "prc_inc_racial"

void main()
{
 int nEvent =GetUserDefinedItemEventNumber();
 object oPC;
 object oItem;

 if (nEvent ==  X2_ITEM_EVENT_ACTIVATE)
  {
   oPC=GetItemActivator();
   oItem=GetItemActivated();
   object oItem=GetItemActivatedTarget();
   effect eEnhance=EffectVisualEffect(VFX_IMP_HASTE);
   int nRace=MyPRCGetRacialType(oPC);

   if (IPGetIsItemEquipable(oItem))
    {
     IPSafeAddItemProperty(oItem,ItemPropertyHaste(),0.0,X2_IP_ADDPROP_POLICY_KEEP_EXISTING);

     if (nRace==RACIAL_TYPE_HALFORC)
      {
       IPSafeAddItemProperty(oItem,ItemPropertyLimitUseByRace(IP_CONST_RACIALTYPE_HALFORC),0.0,X2_IP_ADDPROP_POLICY_REPLACE_EXISTING,TRUE,TRUE);
      }

     else
      {
       IPSafeAddItemProperty(oItem,ItemPropertyLimitUseByRace(IP_CONST_RACIALTYPE_HALFELF),0.0,X2_IP_ADDPROP_POLICY_REPLACE_EXISTING,TRUE,TRUE);
      }

     ApplyEffectToObject(DURATION_TYPE_INSTANT,eEnhance,oPC);
     GiveXPToCreature(oPC,15);
    }

   else
    {
     FloatingTextStringOnCreature("The rune can only enhance equipable items. That was not a valid target.",oPC);
    }
  }
}
