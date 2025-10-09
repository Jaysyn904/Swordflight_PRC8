void main()
{
 object oPC=GetExitingObject();
 object oBelt=GetItemInSlot(INVENTORY_SLOT_BELT,oPC);
 object oItem=GetFirstItemInInventory(oPC);
 int nCount=GetLocalInt(GetModule(),"DWARFWRECK");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oKir=GetObjectByTag("kiroth001");

 if (!GetIsPC(oPC))
  return;

 if (GetTag(oBelt)=="ucraftbelt001")
  DestroyObject(oBelt);

 while (oItem != OBJECT_INVALID)
    {
     if (GetTag(oItem)=="ucraftbelt001")
      {
       DestroyObject(oItem);
      }

     oItem=GetNextItemInInventory(oPC);
    }

 if (nCount >= 6 && nDone==FALSE)
  {
   SetLocalInt(oKir,"PCTALK",2);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
