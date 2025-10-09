//Script for effects of drinking poisoned potion.

#include "x2_inc_switches"
//#include "s_library001"

void main()
{
 int nEvent =GetUserDefinedItemEventNumber();
 object oPC;
 object oItem;

 if (nEvent ==  X2_ITEM_EVENT_ACTIVATE)
  {
   oPC=GetItemActivator();
   oItem=GetItemActivated();

   ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDisease(DISEASE_FILTH_FEVER),oPC); //17280
   //ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectPoison(POISON_ARSENIC),oPC);
   //ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectPoison(POISON_BLUE_WHINNIS),oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectPoison(POISON_SASSONE_LEAF_RESIDUE),oPC);
   FloatingTextStringOnCreature("The potion does not really agree with you.",oPC);
   GiveXPToCreature(oPC,12);
  }
}
