//Check if PC has a weapon equipped
int StartingConditional()
{
 object oItem=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,GetPCSpeaker());

 if (GetIsObjectValid(oItem))
    return TRUE;

 return FALSE;
}
