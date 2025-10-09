//Script for effects of using "Zemquin's Zapper" when targeted on a weapon
//Incorporated part of the "x2_s2_poisonwp" script

#include "x2_inc_switches"
#include "x2_inc_itemprop"

void main()
{
 int nEvent =GetUserDefinedItemEventNumber();
 object oPC;
 object oItem;

 if (nEvent ==  X2_ITEM_EVENT_ACTIVATE)
  {
   oPC=GetItemActivator();
   oItem=GetItemActivated();
   object oTarget=GetItemActivatedTarget();
   effect eVis = EffectVisualEffect(VFX_IMP_PULSE_WIND);

   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);

   if (GetObjectType(oTarget) == OBJECT_TYPE_CREATURE)
    oTarget=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,oTarget);

   if (oTarget == OBJECT_INVALID || GetObjectType(oTarget) != OBJECT_TYPE_ITEM)
    {
     FloatingTextStrRefOnCreature(83359,oPC);  //Invalid target
      return;
    }

   int nType=GetBaseItemType(oTarget);

   if (!IPGetIsMeleeWeapon(oTarget) &&
       !IPGetIsProjectile(oTarget)   &&
       nType != BASE_ITEM_SHURIKEN &&
       nType != BASE_ITEM_DART &&
       nType != BASE_ITEM_THROWINGAXE)
    {
     FloatingTextStrRefOnCreature(83359,oPC);  //Invalid target
      return;
    }


   IPSafeAddItemProperty(oTarget,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_ELECTRICAL,IP_CONST_DAMAGEBONUS_1d12),2160.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING,TRUE,FALSE);
   IPSafeAddItemProperty(oTarget,ItemPropertyVisualEffect(ITEM_VISUAL_ELECTRICAL),2160.0,X2_IP_ADDPROP_POLICY_KEEP_EXISTING,TRUE,FALSE);
  }
}
