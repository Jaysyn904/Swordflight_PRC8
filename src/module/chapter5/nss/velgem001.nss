//Script for using one of Velaran's gems on one of Velaran's weapons.

#include "x2_inc_switches"
#include "x2_inc_ws_smith"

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
   string sTag=GetTag(oWeapon);
   string sNameA=GetName(oWeapon);
   string sNameB=GetStringLeft(sNameA,GetStringLength(sNameA)-2);
   string sDone=GetStringRight(sNameA,2);
   effect eGem=EffectVisualEffect(VFX_IMP_LIGHTNING_S);

  if (sTag=="velss001" || sTag=="velstar001" || sTag=="veldagger001" || sTag=="velrapier001"
       || sTag=="velspear001" || sTag=="veltrident001")
    {
     if (sDone != "+1")
      {
       FloatingTextStringOnCreature("This weapon already has a gem.",oPC);
      }

     else
      {
       if (ReturnEnhancementBonus(oWeapon) < 2)
         IPSafeAddItemProperty(oWeapon,ItemPropertyEnhancementBonus(2),0.0,X2_IP_ADDPROP_POLICY_REPLACE_EXISTING);

       IPSafeAddItemProperty(oWeapon,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_ELECTRICAL,IP_CONST_DAMAGEBONUS_1d4),0.0,X2_IP_ADDPROP_POLICY_REPLACE_EXISTING);
       SetName(oWeapon,sNameB+"+2");
       SetDescription(oWeapon,"This weapon was fashioned long ago by the elven smith Velaran, whose numerous magical forgings have spent the past several centuries being traded back and forth between adventurers and bands of monsters, as the fortunes of battle dictated. Now with one of Velaran's magical gems fused to it as well, it is a weapon of significant power.");
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eGem,oPC);
       FloatingTextStringOnCreature("The gem magically fuses to the weapon when you place it in the socket.",oPC);
      }
    }

  else
   {
    FloatingTextStringOnCreature("This must be used only on one of Velaran's weapons.",oPC);
   }
  }
}
