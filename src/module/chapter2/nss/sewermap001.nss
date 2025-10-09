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

    int nDone=GetLocalInt(GetModule(),"SWRTREASUREAREA");

    if (nDone==FALSE)
    {
     GiveXPToCreature(oPC,25);
     SendMessageToPC(oPC,"You have learned the location of hidden treasure in the sewers.");
     AddJournalQuestEntry("j_sewergold",1,oPC);
     SetLocalInt(GetModule(),"SWRTREASUREAREA",TRUE);
    }
   }
}
