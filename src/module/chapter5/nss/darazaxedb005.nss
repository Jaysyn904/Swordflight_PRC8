//Script to trigger configuration of Daraz Double-axe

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

   SetLocalObject(oPC,"CONFIGITEM",oItem);
   AssignCommand(oPC,ActionStartConversation(OBJECT_SELF,"c_itemconfig008"));
  }
}
