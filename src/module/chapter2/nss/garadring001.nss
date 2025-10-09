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
   int nXP=GetJournalQuestExperience("j_zartrain");
   int nID=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_zartrain");
   int nAsc=GetAssociateType(oPC);

     if (nAsc != ASSOCIATE_TYPE_NONE)
      {
       oPC=GetMaster(oPC);
      }

   if (nID < 4)
    {
     SendMessageToPC(oPC,"You have obtained the Ashaler Ring.");
     AddJournalQuestEntry("j_zartrain",4,oPC);
     GiveXPToCreature(oPC,nXP/5);
    }
  }
}
