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
    oTarget=GetItemInSlot(INVENTORY_SLOT_ARMS,oTarget);

   if (oTarget == OBJECT_INVALID || GetObjectType(oTarget) != OBJECT_TYPE_ITEM)
    {
     FloatingTextStrRefOnCreature(83359,oPC);  //Invalid target
      return;
    }

   int nType=GetBaseItemType(oTarget);

   if (nType != BASE_ITEM_GLOVES &&
       nType != BASE_ITEM_BRACER)
    {
     FloatingTextStrRefOnCreature(83359,oPC);  //Invalid target
      return;
    }

    effect eVis = EffectVisualEffect(VFX_IMP_PULSE_HOLY);

    IPSafeAddItemProperty(oTarget,ItemPropertyDamageBonusVsRace(IP_CONST_RACIALTYPE_CONSTRUCT,IP_CONST_DAMAGETYPE_MAGICAL,IP_CONST_DAMAGEBONUS_2d4),0.0,X2_IP_ADDPROP_POLICY_KEEP_EXISTING,FALSE,FALSE);
    ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
    FloatingTextStringOnCreature("The gloves have been enhanced!",oPC);
  }
}
