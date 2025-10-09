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
   int nXP=GetJournalQuestExperience("j_underdockB");
   int nID=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_underdockB");
   int nAsc=GetAssociateType(oPC);

     if (nAsc != ASSOCIATE_TYPE_NONE)
      {
       oPC=GetMaster(oPC);
      }

   if (nID < 1)
    {
     SendMessageToPC(oPC,"You have found something of interest.");
     AddJournalQuestEntry("j_underdockB",1,oPC);
     GiveXPToCreature(oPC,nXP/4);
    }
  }
}
