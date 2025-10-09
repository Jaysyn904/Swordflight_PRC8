//Check if PC and speaker have same type of weapon equipped
int StartingConditional()
{
   int idr = d6(1);
   if (idr > 1)
        return FALSE;

   object oPCitem=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,GetPCSpeaker());
   object oOSitem=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,OBJECT_SELF);
   int iPCitem=GetBaseItemType(oPCitem);
   int iOSitem=GetBaseItemType(oOSitem);
   if (iPCitem==iOSitem)
           return TRUE;

      return FALSE;
}
