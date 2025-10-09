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

     int nReward=GetJournalQuestExperience("j_dthshdw");

     if (GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_dthshdw") < 2)
      {
       GiveXPToCreature(oPC,nReward/10);
       AddJournalQuestEntry("j_dthshdw",2,oPC);
      }
    }
}
