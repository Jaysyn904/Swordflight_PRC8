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

     string sName=GetName(oItem);

     int nEvil=GetLocalInt(GetModule(),"KOZEVIL");

     if (!GetIsPC(oPC))
      oPC=GetMaster(oPC);

     int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_kozquest");
     int nXP=GetJournalQuestExperience("j_kozquest");

     if (nEvil==TRUE && nQuest < 2)
      {
       GiveXPToCreature(oPC,nXP/3);
       AddJournalQuestEntry("j_kozquest",2,oPC);
      }
    }
}
