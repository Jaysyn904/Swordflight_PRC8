void main()
{
 object oPC=GetFirstPC();
 object oItemB=GetFirstItemInInventory(oPC);

 while (oItemB != OBJECT_INVALID)
  {
   if (GetTag(oItemB)=="gobmap001")
    {
     DestroyObject(oItemB);
    }

   oItemB=GetNextItemInInventory(GetFirstPC());
  }

}
