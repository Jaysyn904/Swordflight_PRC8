//goldpouch001
//when acquired gives the player a random quantity of gold
//based on x2_it_example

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
     int nGold =333+Random(222); //111+Random(250)
     int nAsc=GetAssociateType(oPC);

     if (nAsc != ASSOCIATE_TYPE_NONE)
      {
       oPC=GetMaster(oPC);
      }

     if (!GetIsPC(oPC))
      return;

     FloatingTextStringOnCreature("You have acquired some gold.",oPC,TRUE);
     GiveGoldToCreature(oPC,nGold);
     DestroyObject(oItem);
    }
}
