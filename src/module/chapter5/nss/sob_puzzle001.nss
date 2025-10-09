void main()
{
 object oItem=GetInventoryDisturbItem();
 int nType=GetInventoryDisturbType();
 string sTag=GetTag(oItem);
 int nState=GetLocalInt(OBJECT_SELF,"PUZZLESTATE");
 string sSelf=GetTag(OBJECT_SELF);
 int nID=StringToInt(GetStringRight(sSelf,1));

 if (nID==1)
  {
   if (nType==INVENTORY_DISTURB_TYPE_ADDED)
    {
     if (sTag=="NW_IT_SPARSCR309")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

     else if (sTag=="NW_IT_GEM008")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

     else if (sTag=="NW_IT_TRAP029")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);
    }

   else if (nType==INVENTORY_DISTURB_TYPE_REMOVED)
    {
     if (sTag=="NW_IT_SPARSCR309")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

     else if (sTag=="NW_IT_GEM008")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

     else if (sTag=="NW_IT_TRAP029")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);
    }
  }

 else if (nID==2)
  {
   if (nType==INVENTORY_DISTURB_TYPE_ADDED)
    {
     if (sTag=="NW_IT_SPARSCR310")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

     else if (sTag=="NW_IT_GEM006")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

     else if (sTag=="NW_IT_TRAP021")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);
    }

   else if (nType==INVENTORY_DISTURB_TYPE_REMOVED)
    {
     if (sTag=="NW_IT_SPARSCR310")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

     else if (sTag=="NW_IT_GEM006")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

     else if (sTag=="NW_IT_TRAP021")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);
    }
  }

 else if (nID==3)
  {
   if (nType==INVENTORY_DISTURB_TYPE_ADDED)
    {
     if (sTag=="NW_IT_SPARSCR502")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

     else if (sTag=="NW_IT_GEM005")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

     else if (sTag=="NW_IT_TRAP025")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);
    }

   else if (nType==INVENTORY_DISTURB_TYPE_REMOVED)
    {
     if (sTag=="NW_IT_SPARSCR502")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

     else if (sTag=="NW_IT_GEM005")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

     else if (sTag=="NW_IT_TRAP025")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);
    }
  }

 else if (nID==4)
  {
   if (nType==INVENTORY_DISTURB_TYPE_ADDED)
    {
     if (sTag=="X2_IT_SPARSCR301")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

     else if (sTag=="NW_IT_GEM012")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

     else if (sTag=="NW_IT_TRAP033")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);
    }

   else if (nType==INVENTORY_DISTURB_TYPE_REMOVED)
    {
     if (sTag=="X2_IT_SPARSCR301")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

     else if (sTag=="NW_IT_GEM012")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

     else if (sTag=="NW_IT_TRAP033")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);
    }
  }

 else if (nID==5)
  {
   if (nType==INVENTORY_DISTURB_TYPE_ADDED)
    {
     if (sTag=="NW_IT_SPARSCR507")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

     else if (sTag=="opal001")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

     else if (sTag=="NW_IT_TRAP017")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);
    }

   else if (nType==INVENTORY_DISTURB_TYPE_REMOVED)
    {
     if (sTag=="NW_IT_SPARSCR507")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

     else if (sTag=="opal001")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

     else if (sTag=="NW_IT_TRAP017")
      SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);
    }
  }
}
