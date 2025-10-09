void main()
{
 object oItem=GetInventoryDisturbItem();
 int nTypeA=GetBaseItemType(oItem);
 int nTypeB=GetInventoryDisturbType();
 string sTag=GetTag(oItem);
 int nState=GetLocalInt(OBJECT_SELF,"PUZZLESTATE");
 string sSelf=GetTag(OBJECT_SELF);
 int nID=StringToInt(GetStringRight(sSelf,1));

 if (nID==1)
  {
   if (nTypeB==INVENTORY_DISTURB_TYPE_ADDED)
    {
     if (sTag=="golbonepart001")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

     else if (sTag=="NW_IT_SPARSCR309")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

     else if (nTypeA==BASE_ITEM_SHORTSPEAR)
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);
    }

   else if (nTypeB==INVENTORY_DISTURB_TYPE_REMOVED)
    {
     if (sTag=="golbonepart001")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

     else if (sTag=="NW_IT_SPARSCR309")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

     else if (nTypeA==BASE_ITEM_SHORTSPEAR)
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);
    }
  }

 else if (nID==2)
  {
   if (nTypeB==INVENTORY_DISTURB_TYPE_ADDED)
    {
     if (sTag=="golironpart001")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

     else if (sTag=="NW_IT_SPARSCR310")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

     else if (nTypeA==BASE_ITEM_HALBERD)
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);
    }

   else if (nTypeB==INVENTORY_DISTURB_TYPE_REMOVED)
    {
     if (sTag=="golironpart001")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

     else if (sTag=="NW_IT_SPARSCR310")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

     else if (nTypeA==BASE_ITEM_HALBERD)
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);
    }
  }

 else if (nID==3)
  {
   if (nTypeB==INVENTORY_DISTURB_TYPE_ADDED)
    {
     if (sTag=="golstonepart001")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

     else if (sTag=="nw_it_sparscr315")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

     else if (nTypeA==BASE_ITEM_GREATSWORD)
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);
    }

   else if (nTypeB==INVENTORY_DISTURB_TYPE_REMOVED)
    {
     if (sTag=="golstonepart001")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

     else if (sTag=="nw_it_sparscr315")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

     else if (nTypeA==BASE_ITEM_GREATSWORD)
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);
    }
  }

 else if (nID==4)
  {
   if (nTypeB==INVENTORY_DISTURB_TYPE_ADDED)
    {
     if (sTag=="golclaypart001")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

     else if (sTag=="NW_IT_SPARSCR507")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

     else if (nTypeA==BASE_ITEM_HEAVYFLAIL)
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);
    }

   else if (nTypeB==INVENTORY_DISTURB_TYPE_REMOVED)
    {
     if (sTag=="golclaypart001")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

     else if (sTag=="NW_IT_SPARSCR507")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

     else if (nTypeA==BASE_ITEM_HEAVYFLAIL)
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);
    }
  }
}
