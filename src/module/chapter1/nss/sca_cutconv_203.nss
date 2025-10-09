void main()
{
 object oPC=GetPCSpeaker();
 object oZar=GetObjectByTag("zarala001");

 object oZarstuff = GetFirstItemInInventory(oZar);

 while (oZarstuff != OBJECT_INVALID)
  {
   if (GetTag(oZarstuff) != "zararm001" && GetTag(oZarstuff) != "zarcloak001")
// && GetTag(oZarstuff) != "zarlute001" && GetTag(oZarstuff) != "bardicring001" && GetTag(oZarstuff) != "NW_WDBQS001")
    {
     CopyItem(oZarstuff,oPC);
     DestroyObject(oZarstuff);
    }

   oZarstuff=GetNextItemInInventory(oZar);
  }

}
