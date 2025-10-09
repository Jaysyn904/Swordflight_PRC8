#include "x2_inc_switches"
#include "x2_inc_ws_smith"
//#include "x2_inc_itemprop"

void main()
{
 int nEvent=GetUserDefinedItemEventNumber();
 object oPC;
 object oItem;

 if (nEvent ==  X2_ITEM_EVENT_ACTIVATE)
  {
   oPC=GetItemActivator();
   oItem=GetItemActivated();

   SetLocalObject(oPC,"CONFIGITEM",oItem);
   AssignCommand(oPC,ActionStartConversation(OBJECT_SELF,"c_itemconfig003"));
  }

   /*object oWeapon=GetItemActivatedTarget();
   string sNameA=GetName(oWeapon);
   string sNameB=GetStringLeft(sNameA,GetStringLength(sNameA)-2);
   string sNameC=GetStringRight(sNameA,2);
   effect eVis=EffectVisualEffect(VFX_IMP_MAGBLUE);

   if (GetIsObjectValid(oWeapon) && IPGetIsMeleeWeapon(oWeapon))
    {
     if (ReturnEnhancementBonus(oWeapon) < 3)
      {
       IPSafeAddItemProperty(oWeapon,ItemPropertyEnhancementBonus(3),0.0,X2_IP_ADDPROP_POLICY_REPLACE_EXISTING);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
       FloatingTextStringOnCreature("The weapon's power has been enhanced.",oPC);

       if (sNameC=="+2")
        SetName(oWeapon,sNameB+"+3");
      }

     else
      FloatingTextStringOnCreature("The weapon's enhancement was already +3 or greater.",oPC);
    }

   else
     FloatingTextStringOnCreature("The rune can only enhance melee weapons. That was not a valid target.",oPC);
  }*/
}
