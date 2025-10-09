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
   int nDone=GetLocalInt(GetModule(),"ROGUESTONE");

   if (GetAssociateType(oPC) != ASSOCIATE_TYPE_NONE)
    oPC=GetMaster(oPC);

   int nQuestA=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_dark");
   int nQuestB=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_celestial");

   if (nDone==FALSE)
    {
     SendMessageToPC(oPC,"You have found a Rogue Stone.");
     GiveXPToCreature(oPC,100);
     SetLocalInt(GetModule(),"ROGUESTONE",TRUE);

     if (nQuestA==2)
      AddJournalQuestEntry("j_dark",3,oPC);

     if (nQuestB==1)
      AddJournalQuestEntry("j_celestial",2,oPC);
    }
  }
}
