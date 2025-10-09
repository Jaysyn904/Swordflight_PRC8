//Check if PC has a weapon equipped, with random factor
int StartingConditional()
{
 int ndr = d6(1);

 if (ndr > 1)
    return FALSE;

 object oItem=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,GetPCSpeaker());

 if (GetIsObjectValid(oItem))
    return TRUE;

 return FALSE;
}
