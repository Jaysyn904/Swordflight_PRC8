//Script for effects of using "Paladin's Holy Rune +1"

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

   /*if (GetLevelByClass(CLASS_TYPE_PALADIN,oPC) < 1)
    {
     FloatingTextStringOnCreature("Only Paladins can use this item.",oPC);
    } else*/

   if (GetIsObjectValid(oWeapon) && IPGetIsMeleeWeapon(oWeapon))
    {
     /*itemproperty ipWeapon=GetFirstItemProperty(oWeapon);

     while (GetIsItemPropertyValid(ipWeapon))
      {
       RemoveItemProperty(oWeapon,ipWeapon);

       ipWeapon=GetNextItemProperty(oWeapon);
      }*/

       IPRemoveAllItemProperties(oWeapon,DURATION_TYPE_PERMANENT);
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyEnhancementBonus(1),oWeapon);
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonusVsAlign(IP_CONST_ALIGNMENTGROUP_EVIL,3),oWeapon);
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonusVsAlign(IP_CONST_ALIGNMENTGROUP_EVIL,IP_CONST_DAMAGETYPE_DIVINE,IP_CONST_DAMAGEBONUS_1d4),oWeapon);
       //AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonusVsAlign(IP_CONST_ALIGNMENTGROUP_EVIL,IP_CONST_DAMAGETYPE_SONIC,IP_CONST_DAMAGEBONUS_1d4),oWeapon);
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyLimitUseByClass(IP_CONST_CLASS_PALADIN),oWeapon);
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyVisualEffect(ITEM_VISUAL_HOLY),oWeapon);
       SetName(oWeapon,"Paladin's "+sName);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectVisualEffect(VFX_IMP_HOLY_AID),oPC);
       GiveXPToCreature(oPC,50);
    }

   else
    {
     FloatingTextStringOnCreature("The rune can only enhance melee weapons. That was not a valid target.",oPC);
    }
  }
}
