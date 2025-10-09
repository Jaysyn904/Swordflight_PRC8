//Acquire/Activation script for torn piece of map to Hidden Stronghold

#include "x2_inc_switches"

void main()
{
 int nEvent=GetUserDefinedItemEventNumber();
 object oPC;
 object oMap;
 int nXP=GetJournalQuestExperience("j_hidefort");
 int nReward=nXP/3;
 object oMod=GetModule();
 int nDone=GetLocalInt(oMod,"UMAP");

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
     if (GetTag(oItemA)=="umap002")
      {
       nItem=nItem+1;
      }

     oItemA=GetNextItemInInventory(oPC);
    }

   if (nDone==6)
    AssignCommand(oPC,SpeakString("You have alreay completed the map."));

   else if (nItem < 5)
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

     ExecuteScript("umap003",oPC);
     CreateItemOnObject("umap003",oPC);
     AddJournalQuestEntry("j_hidefort",3,oPC);
     GiveXPToCreature(oPC,nReward);
     SetLocalInt(oMod,"UMAP",6);
    }
  }

 else if (nEvent == X2_ITEM_EVENT_ACQUIRE)
  {
   oPC=GetModuleItemAcquiredBy();
   oMap=GetModuleItemAcquired();
   int nMap=GetLocalInt(GetModule(),"MAPPIECE")+1;

   if (nMap==1)
    {
     AddJournalQuestEntry("j_hidefort",1,oPC);
    }

   else if (nMap==5)
    {
     AddJournalQuestEntry("j_hidefort",2,oPC);
    }

   SetLocalInt(GetModule(),"MAPPIECE",nMap);
  }
}
