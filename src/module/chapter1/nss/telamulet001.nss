//telamulet001
//disappears when acquired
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
     int nAsc=GetAssociateType(oPC);

     if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }
     if (GetIsPC(oPC))
     {
      FloatingTextStringOnCreature("As soon as you pick up this object, it mysteriously vanishes.",oPC,TRUE);
      DestroyObject(oItem);
      GiveXPToCreature(oPC,25);
     }

    }
}
