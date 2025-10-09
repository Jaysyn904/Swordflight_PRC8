//Script for effects of ingesting black lotus.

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

   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,EffectConfused(),oPC,1260.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,EffectAbilityDecrease(ABILITY_WISDOM,3),oPC,1260.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,EffectACDecrease(1),oPC,1260.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,EffectAttackDecrease(1),oPC,1260.0);
   GiveXPToCreature(oPC,15);
   FloatingTextStringOnCreature("Ingesting the black lotus will cause you to be confused and disoriented for several hours.",oPC);
   AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
   AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,1);
   //DestroyObject(oItem);
  }
}
