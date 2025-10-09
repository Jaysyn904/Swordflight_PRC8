void main()
{
 object oEnter=GetEnteringObject();
 object oRingA=GetItemInSlot(INVENTORY_SLOT_RIGHTRING,oEnter);
 object oRingB=GetItemInSlot(INVENTORY_SLOT_LEFTRING,oEnter);
 object oChest=GetObjectByTag("zarstuffdump001");

 if (!GetIsPC(oEnter) && GetTag(oEnter)=="zarala001"
     && GetLocalInt(OBJECT_SELF,"ZARDONE")==FALSE)
  {
   DestroyObject(GetItemPossessedBy(oEnter,"zarbow001"));

   if (GetTag(GetItemInSlot(INVENTORY_SLOT_CHEST,oEnter)) != "zararm001")
    {
     AssignCommand(oEnter,ActionEquipItem(GetItemPossessedBy(oEnter,"zararm001"),INVENTORY_SLOT_CHEST));
    }

   if (GetIsObjectValid(oRingA) && GetTag(oRingA) == "bardicring001")
    {
     SetDroppableFlag(oRingA,FALSE);
     CopyItem(oRingA,oChest);
     DestroyObject(oRingA);
    }

   else if (GetIsObjectValid(oRingB) && GetTag(oRingB) == "bardicring001")
    {
     SetDroppableFlag(oRingB,FALSE);
     CopyItem(oRingB,oChest);
     DestroyObject(oRingB);
    }

   object oZarstuff = GetFirstItemInInventory(oEnter);
   while (oZarstuff != OBJECT_INVALID)
    {
     if (GetTag(oZarstuff)=="zarlute001" || GetTag(oZarstuff)=="bardicring001")
      {
       SetDroppableFlag(oZarstuff,FALSE);
      }

     if (GetTag(oZarstuff) != "zararm001" && GetTag(oZarstuff) != "zarcloak001")
      {
       CopyItem(oZarstuff,oChest);
       DestroyObject(oZarstuff);
      }

     oZarstuff=GetNextItemInInventory(oEnter);
    }

   SetLocalInt(OBJECT_SELF,"ZARDONE",TRUE);
  }
}
