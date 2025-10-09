#include "x2_inc_switches"
#include "x2_inc_itemprop"
#include "nw_i0_plot"
//#include "NW_I0_GENERIC"

void RemoveWeapons(object oPC, location lLoc, object oDump)
{
 int nSlot;

 object oItem=GetFirstItemInInventory(oPC);
 int nType=GetBaseItemType(oItem);

 while(oItem != OBJECT_INVALID)
  {
   if(IPGetIsMeleeWeapon(oItem) || IPGetIsRangedWeapon(oItem)
      || nType==BASE_ITEM_SHURIKEN || nType==BASE_ITEM_THROWINGAXE || nType==BASE_ITEM_DART)
    {
     CopyObject(oItem,lLoc,oDump);
     DestroyObject(oItem);
    }

   oItem=GetNextItemInInventory(oPC);
   nType=GetBaseItemType(oItem);
  }

 for(nSlot=INVENTORY_SLOT_HEAD; nSlot <= INVENTORY_SLOT_BOLTS; nSlot++)
  {
   oItem=GetItemInSlot(nSlot,oPC);

   if(IPGetIsMeleeWeapon(oItem) || IPGetIsRangedWeapon(oItem)
      || nType==BASE_ITEM_SHURIKEN || nType==BASE_ITEM_THROWINGAXE || nType==BASE_ITEM_DART)
    {
     CopyObject(oItem,lLoc,oDump);
     DestroyObject(oItem);
    }
  }
}

void main()
{
    int nEvent =GetUserDefinedItemEventNumber();
    object oPC;
    object oItem;

    object oMod=GetModule();

    if (nEvent == X2_ITEM_EVENT_ACTIVATE)
    {
     oPC = GetItemActivator();
     oItem  = GetItemActivated();
     object oTarget=GetItemActivatedTarget();

     /*int nCheck=GetLocalInt(GetArea(oPC),"PCHERE");
     string sCheck=IntToString(nCheck);

     AssignCommand(oPC,SpeakString("PCHERE: "+sCheck));*/

     /*string sSet=GetLocalString(oTarget,"TRANSPORTSET");
     FloatingTextStringOnCreature(sSet,oPC);*/

     string sTag=GetTag(oTarget);
     FloatingTextStringOnCreature(sTag,oPC);
    }
}
