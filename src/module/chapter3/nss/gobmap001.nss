//Acquire/Activation script for torn piece of goblin map

#include "x2_inc_switches"

void main()
{
 int nEvent =GetUserDefinedItemEventNumber();
 object oPC;
 object oMap;
 int nXP=GetJournalQuestExperience("j_rndfarm");
 int nReward=nXP/4;
 object oMod=GetModule();
 int nDone=GetLocalInt(oMod,"GOBLINMAP");

 if (nEvent ==  X2_ITEM_EVENT_ACTIVATE)
  {
   oPC=GetItemActivator();
   oMap=GetItemActivated();
   object oItemA=GetFirstItemInInventory(oPC);
   //object oItemB=GetFirstItemInInventory(GetFirstPC());
   //int nDest;

   int nItem=0;

   while (oItemA != OBJECT_INVALID)
    {
     if (GetTag(oItemA)=="gobmap001")
      {
       nItem=nItem+1;
      }

     oItemA=GetNextItemInInventory(oPC);
    }

   if (nDone==7)
    AssignCommand(oPC,SpeakString("You have alreay completed the map."));

   else if (nItem < 6)
    AssignCommand(oPC,SpeakString("You have not yet acquired all the pieces of the map."));

   else
    {
     /*while (oItemB != OBJECT_INVALID)
      {
       if (GetTag(oItemB)=="gobmap001")
        {
         DestroyObject(oItemB);
        }

       oItemB=GetNextItemInInventory(GetFirstPC());
      }*/

     //for (nDest=1; nDest < 7; nDest++)
      //DestroyObject(GetItemPossessedBy(GetFirstPC(),"gobmap001"));

     ExecuteScript("gobmap003",oPC);
     CreateItemOnObject("gobmap002",oPC);
     AddJournalQuestEntry("j_rndfarm",4,oPC);
     GiveXPToCreature(oPC,nReward);
     SetLocalInt(oMod,"GOBLINMAP",7);
    }
  }

 else if (nEvent == X2_ITEM_EVENT_ACQUIRE)
  {
   oPC=GetModuleItemAcquiredBy();
   oMap=GetModuleItemAcquired();

   AddJournalQuestEntry("j_rndfarm",3,oPC);
  }
}
