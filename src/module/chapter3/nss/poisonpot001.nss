//Script for effects of drinking poisoned potion.

#include "x2_inc_switches"

void main()
{
 int nEvent =GetUserDefinedItemEventNumber();
 object oPC;
 object oItem;

 if (nEvent ==  X2_ITEM_EVENT_ACTIVATE)
  {
   oPC=GetItemActivator();
   oItem=GetItemActivated();

   ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDisease(DISEASE_FILTH_FEVER),oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectPoison(POISON_SASSONE_LEAF_RESIDUE),oPC);
   FloatingTextStringOnCreature("The potion does not really agree with you.",oPC);
   GiveXPToCreature(oPC,18);
  }
}
