#include "x2_inc_itemprop"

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
 object oPC=GetPCSpeaker();
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");
 object oRack=GetObjectByTag("pl_tqrack001");
 location lDump=GetLocation(oRack);
 object oSivad=GetObjectByTag("sivad001");
 object oJumpA=GetObjectByTag("wp_tqprison001");
 object oJumpB=GetObjectByTag("wp_tqprison002");

 if (nTalk==1)
  {
   SetLocalInt(OBJECT_SELF,"PCTALK",2);
   RemoveWeapons(oPC,lDump,oRack);
   SetLocalInt(oSivad,"PCTALK",1);
   AssignCommand(oPC,JumpToLocation(GetLocation(oJumpA)));
   AssignCommand(oSivad,JumpToLocation(GetLocation(oJumpB)));
   DelayCommand(4.5,FloatingTextStringOnCreature("The Watch strips you of your weapons, and takes you to their dungeons, where you spend some time being questioned.",oPC));
  }
}
