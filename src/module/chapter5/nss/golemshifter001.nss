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
   effect eShift=SupernaturalEffect(EffectPolymorph(POLYMORPH_TYPE_IRON_GOLEM));

   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eShift,oPC,720.0);
  }
}
