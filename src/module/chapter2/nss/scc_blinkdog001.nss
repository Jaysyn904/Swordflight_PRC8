int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oRod=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,oPC);

 if (GetTag(oRod)=="dogrod001")
  return TRUE;

 return FALSE;
}
