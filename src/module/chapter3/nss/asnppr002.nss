#include "x2_inc_switches"

void main()
{
 int nEvent=GetUserDefinedItemEventNumber();
 object oPC;
 object oItem;
 int nXP=GetJournalQuestExperience("j_zorak");

 if (nEvent == X2_ITEM_EVENT_ACQUIRE)
  {
   oPC=GetModuleItemAcquiredBy();
   oItem=GetModuleItemAcquired();
   int nDone=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_zorak");
   object oRay=GetNearestObjectByTag("raythan001");

   if (GetAssociateType(oPC) != ASSOCIATE_TYPE_NONE)
    oPC=GetMaster(oPC);

   if (GetIsPC(oPC) && nDone < 1)
    {
     GiveXPToCreature(oPC,nXP/6);
     SendMessageToPC(oPC,"You have learned of Zorak's desire for revenge against you.");
     AddJournalQuestEntry("j_zorak",1,oPC);
    }
  }
}
