#include "x2_inc_switches"

void main()
{
    int nEvent =GetUserDefinedItemEventNumber();
    object oPC;
    object oItem;


    if (nEvent == X2_ITEM_EVENT_ACQUIRE)
    {
     oPC = GetModuleItemAcquiredBy();
     oItem  = GetModuleItemAcquired();

     string sName=GetName(oItem);

     if (GetIsPC(oPC))
      {
       AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
       FloatingTextStringOnCreature("Possession of the "+sName+" exerts a corrupting influence. Your alignment has shifted towards evil.",oPC);
      }
    }
}
