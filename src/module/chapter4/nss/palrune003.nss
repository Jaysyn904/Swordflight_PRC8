//Script for effects of using "Holy Avenger Rune"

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
   object oWeapon=GetItemActivatedTarget();
   string sName=GetName(oWeapon);
   effect eVis=EffectVisualEffect(VFX_IMP_GOOD_HELP);

   /*if (GetLevelByClass(CLASS_TYPE_PALADIN,oPC) < 1)
    {
     FloatingTextStringOnCreature("Only Paladins can use this item.",oPC);
    } else*/

   if (GetIsObjectValid(oWeapon) && IPGetIsMeleeWeapon(oWeapon))
    {
     IPSafeAddItemProperty(oWeapon,ItemPropertyHolyAvenger());
     //IPSafeAddItemProperty(oWeapon,ItemPropertyVisualEffect(ITEM_VISUAL_HOLY));
     //SetName(oWeapon,"Holy Avenger "+sName);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
     GiveXPToCreature(oPC,50);
    }

   else
    {
     FloatingTextStringOnCreature("The rune can only enhance melee weapons. That was not a valid target.",oPC);
    }
  }
}
