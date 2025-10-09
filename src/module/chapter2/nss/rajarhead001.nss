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

     int nReward=GetJournalQuestExperience("j_rajar");

     if (GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_rajar") < 9)
      {
       GiveXPToCreature(oPC,nReward/4);
       AddJournalQuestEntry("j_rajar",9,oPC);
      }
    }
}
