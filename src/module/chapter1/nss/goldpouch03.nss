//goldpouch03
//when acquired gives the player a random quantity of gold.
//based on x2_it_example

#include "x2_inc_switches"

void main()
{
    int nEvent =GetUserDefinedItemEventNumber();
    object oPC;
    object oItem;

//SendMessageToPC(GetFirstPC(),IntToString(nEvent));


    if (nEvent == X2_ITEM_EVENT_ACQUIRE)
    {
     oPC = GetModuleItemAcquiredBy();
     oItem  = GetModuleItemAcquired();
     int nGold = 50+d100(2);
     int nAsc=GetAssociateType(oPC);

     if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

        FloatingTextStringOnCreature("You have acquired some gold.",oPC,TRUE);
        GiveGoldToCreature(oPC,nGold);
        DestroyObject(oItem);

     /*if (GetAlignmentGoodEvil(oPC)==ALIGNMENT_GOOD)
     {
      AdjustAlignment(oPC,ALIGNMENT_EVIL,2);
     }

     else
     {
      AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
     }*/
    }
}
