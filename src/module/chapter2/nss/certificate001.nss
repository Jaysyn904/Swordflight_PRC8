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

     int nReward=GetJournalQuestExperience("j_saman");
     int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_saman");

     if (nJournal < 3)
      {
       GiveXPToCreature(oPC,nReward*2);
       AddJournalQuestEntry("j_saman",3,oPC);
      }
    }
}
