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
   int nID=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_inasletter");
   int nDone=GetLocalInt(GetModule(),"INASTABDONE");
   int nXP=GetJournalQuestExperience("j_inasletter");
   int nAsc=GetAssociateType(oPC);

     if (nAsc != ASSOCIATE_TYPE_NONE)
      {
       oPC=GetMaster(oPC);
      }

   if (nDone==FALSE)
    {
     if (nID==2)
      {
       AssignCommand(oPC,SpeakString("Hmn, I think this would be of interest to Inas Senkhar."));
       AddJournalQuestEntry("j_inasletter",3,oPC);
      }

     SendMessageToPC(oPC,"You have found something of interest.");
     GiveXPToCreature(oPC,nXP/6);
     SetLocalInt(GetModule(),"INASTABDONE",TRUE);
    }
  }
}
