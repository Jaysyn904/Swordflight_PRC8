//Script for effects of using "Vial of Poison"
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

   if (!GetHasFeat(FEAT_USE_POISON,oPC))
    {
     FloatingTextStrRefOnCreature(84420,oPC);
     //FloatingTextStringOnCreature("*Failure! You do not have sufficient competence with poisons to apply this properly.*",oPC);
      return;
    }

   /*if (IPGetItemHasItemOnHitPropertySubType(oTarget, 19)) // 19 == itempoison
    {
     FloatingTextStrRefOnCreature(83407,oPC); // weapon already poisoned
      return;
    }*/

    effect eVis = EffectVisualEffect(VFX_IMP_PULSE_NATURE);
    itemproperty ipPoisonA=ItemPropertyOnHitProps(IP_CONST_ONHIT_ITEMPOISON,IP_CONST_ONHIT_SAVEDC_22,IP_CONST_POISON_1D2_CONDAMAGE);
    //itemproperty ipPoisonB=ItemPropertyOnHitProps(IP_CONST_ONHIT_ITEMPOISON,IP_CONST_ONHIT_SAVEDC_22,IP_CONST_POISON_1D2_STRDAMAGE);
    //AddItemProperty(DURATION_TYPE_TEMPORARY,ipPoisonA,oTarget,2160.0); //8640.0=24 hrs.
    //AddItemProperty(DURATION_TYPE_TEMPORARY,ipPoisonB,oTarget,2160.0);
    //IPSafeAddItemProperty(oTarget,ipPoisonB,8640.0,X2_IP_ADDPROP_POLICY_KEEP_EXISTING,FALSE,FALSE);
    IPSafeAddItemProperty(oTarget,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_ACID,IP_CONST_DAMAGEBONUS_1d8),2160.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING,TRUE,FALSE);
    IPSafeAddItemProperty(oTarget,ipPoisonA,2160.0,X2_IP_ADDPROP_POLICY_KEEP_EXISTING,TRUE,TRUE);
    IPSafeAddItemProperty(oTarget,ItemPropertyVisualEffect(ITEM_VISUAL_ACID),2160.0,X2_IP_ADDPROP_POLICY_KEEP_EXISTING,TRUE,FALSE);
    ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
    FloatingTextStrRefOnCreature(83361,oPC); //Weapon is coated with poison
  }
}
