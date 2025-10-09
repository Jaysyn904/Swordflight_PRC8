#include "x2_inc_switches"
void main()
{
 int nEvent=GetUserDefinedItemEventNumber();
 object oPC;
 object oItem;

 if (nEvent ==  X2_ITEM_EVENT_ACTIVATE)
  {
   oPC=GetItemActivator();
   oItem=GetItemActivated();

   SetLocalObject(oPC,"CONFIGITEM",oItem);
   AssignCommand(oPC,ActionStartConversation(OBJECT_SELF,"c_itemconfig007"));
  }

 /*else if (nEvent == X2_ITEM_EVENT_ACQUIRE)
  {
   oPC = GetModuleItemAcquiredBy();
   oItem  = GetModuleItemAcquired();
   int nXP=GetJournalQuestExperience("j_stormthrow");
   int nReward;

   if (GetAssociateType(oPC) != ASSOCIATE_TYPE_NONE)
    oPC=GetMaster(oPC);

   int nCount=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_stormthrow");

   if (GetHasFeat(FEAT_GOOD_AIM,oPC))
    nReward=nXP/2;

   else
    nReward=nXP/6;

   if (nCount < 1)
    {
     AddJournalQuestEntry("j_stormthrow",1,oPC);
     GiveXPToCreature(oPC,nReward);
    }

   else if (nCount==1)
    {
     AddJournalQuestEntry("j_stormthrow",2,oPC);
     GiveXPToCreature(oPC,nReward);
    }

   else if (nCount==2)
    {
     AddJournalQuestEntry("j_stormthrow",3,oPC);
     GiveXPToCreature(oPC,nReward);
    }
  }*/
}
