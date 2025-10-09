//Script for effects of drinking the "Elixir of Healing."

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

   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,EffectConfused(),oPC,120.0);
   GiveXPToCreature(oPC,15);
   FloatingTextStringOnCreature("Drinking the potion temporarily muddles your head. You should not have wasted it on yourself.",oPC);
   AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
   AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,1);
   //SetPlotFlag(oItem,FALSE);
   DestroyObject(oItem);
  }
}
