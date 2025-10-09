//Check if PC and speaker have same type of weapon equipped
int StartingConditional()
{
 int ndr = d6(1);

 if (ndr > 1)
    return FALSE;

 object oPCitem=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,GetPCSpeaker());
 object oOSitem=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,OBJECT_SELF);
 int nPCitem=GetBaseItemType(oPCitem);
 int nOSitem=GetBaseItemType(oOSitem);

 if (GetIsObjectValid(oPCitem) && GetIsObjectValid(oOSitem) && nPCitem==nOSitem)
    return TRUE;

 return FALSE;
}
