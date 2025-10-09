int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oShirt=GetItemInSlot(INVENTORY_SLOT_CHEST,oPC);

 if (GetLocalInt(OBJECT_SELF,"PCTALK") < 1)
  return FALSE;

 if (GetTag(oShirt)=="monkshirt001")
  return FALSE;

 return TRUE;
}
