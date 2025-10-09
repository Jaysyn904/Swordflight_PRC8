int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetFirstItemInInventory(oPC);
 int nItem=0;

 while (oItem != OBJECT_INVALID)
  {
   if (GetTag(oItem)=="hlfbowpart001")
    {
     nItem=nItem+1;
    }

   oItem=GetNextItemInInventory(oPC);
  }

 if (nItem > 2)
  return TRUE;

 return FALSE;
}
