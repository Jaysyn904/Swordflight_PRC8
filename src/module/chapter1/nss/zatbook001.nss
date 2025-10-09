//zatbook001
//Activated when the PC recovers the Tome of Zataroth
//will then give him XP, update his journal
//and trigger the arrival of the Hooded Mage
//based on x2_it_example

#include "x2_inc_switches"

void main()
{
    int nEvent =GetUserDefinedItemEventNumber();
    object oPC;
    object oItem;
    object oArea=GetObjectByTag("ShiftingSands003");

    if (nEvent == X2_ITEM_EVENT_ACQUIRE)
    {
        oPC=GetModuleItemAcquiredBy();
        oItem=GetModuleItemAcquired();

     if (GetIsPC(oPC) && GetLocalInt(GetModule(),"ZATBOOK")==1)
       {
        SetLocalInt(GetModule(),"ZATBOOK",2);
        GiveXPToCreature(oPC,75);
        AddJournalQuestEntry("j_zatbook",4,oPC);
        SignalEvent(oArea,EventUserDefined(102));
       }
    }
}
