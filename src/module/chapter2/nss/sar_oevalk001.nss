void main()
{
 object oPC=GetEnteringObject();
 object oZar=GetObjectByTag("zarala001");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oChestA=GetObjectByTag("pl_yourchest001");
 object oChestB=GetObjectByTag("pl_yourchest002");
 object oItem=GetFirstItemInInventory(oChestA);
 location lChest=GetLocation(oChestB);

 if (nDone==TRUE)
  return;

 if (!GetIsPC(oPC))
  return;

 while (oItem != OBJECT_INVALID)
  {
   if (GetTag(oItem)=="NW_IT_CONTAIN001")
     {
      CreateItemOnObject("nw_it_contain001",oChestB);
      //DestroyObject(oItem);
     }

   else if (GetTag(oItem)=="NW_IT_CONTAIN002")
     {
      CreateItemOnObject("nw_it_contain002",oChestB);
      //DestroyObject(oItem);
     }

   else if (GetTag(oItem)=="NW_IT_CONTAIN003")
     {
      CreateItemOnObject("nw_it_contain003",oChestB);
      //DestroyObject(oItem);
     }

   else if (GetTag(oItem)=="NW_IT_CONTAIN004")
     {
      CreateItemOnObject("nw_it_contain004",oChestB);
      //DestroyObject(oItem);
     }

   else if (GetTag(oItem)=="NW_IT_CONTAIN005")
    {
     CreateItemOnObject("nw_it_contain005",oChestB);
     //DestroyObject(oItem);
    }

   else if (GetTag(oItem)=="NW_IT_CONTAIN006")
    {
     CreateItemOnObject("nw_it_contain006",oChestB);
     //DestroyObject(oItem);
    }

   else
    {
     CopyObject(oItem,lChest,oChestB);
     DestroyObject(oItem);
    }

   oItem = GetNextItemInInventory(oChestA);
  }

 SetPlotFlag(oZar,FALSE);
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
