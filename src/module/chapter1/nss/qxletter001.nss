//qxletter001
//Activated when the PC acquires Letter to Quirixea
//will then give him XP, update his journal

#include "x2_inc_switches"

void main()
{
    int nEvent =GetUserDefinedItemEventNumber();
    object oPC;
    object oItem;

    if (nEvent == X2_ITEM_EVENT_ACQUIRE)
    {
     oPC=GetModuleItemAcquiredBy();
     oItem=GetModuleItemAcquired();
     int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_aranea");
     int nXP=GetJournalQuestExperience("j_aranea");

     if (GetIsPC(oPC) && nJournal < 1)
       {
        AddJournalQuestEntry("j_aranea",2,oPC);
        GiveXPToCreature(oPC,nXP);
        SendMessageToPC(oPC,"You have learned about Quirixea and the humanoid army.");
       }

      else if (GetIsPC(oPC) && nJournal == 1)
       {
        AddJournalQuestEntry("j_aranea",3,oPC);
        GiveXPToCreature(oPC,nXP);
        SendMessageToPC(oPC,"You have learned about Quirixea and the humanoid army.");
       }
    }
}
