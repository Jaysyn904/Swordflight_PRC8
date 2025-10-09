int StartingConditional()
{
  int idr = d2(1);
   if (idr > 1)
        return FALSE;

 object oItem=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,GetPCSpeaker());
 if(GetIsObjectValid(oItem))
    return TRUE;

    return FALSE;
}


