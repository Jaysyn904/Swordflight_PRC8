void main()
{
 object oItem=GetInventoryDisturbItem();
 int nType=GetInventoryDisturbType();
 string sTag=GetTag(oItem);
 int nState=GetLocalInt(OBJECT_SELF,"PUZZLESTATE");
 string sSelf=GetTag(OBJECT_SELF);
 int nID=StringToInt(GetStringRight(sSelf,1));
 int nPieceA=GetLocalInt(OBJECT_SELF,"PIECEA");
 int nPieceB=GetLocalInt(OBJECT_SELF,"PIECEB");

 if (nID==1)
  {
   if (nType==INVENTORY_DISTURB_TYPE_ADDED)
    {
     if (sTag=="NW_ASHSW001")
      {
       if (nPieceA < 1)
        SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

       SetLocalInt(OBJECT_SELF,"PIECEA",nPieceA+1);
      }

     else if (sTag=="NW_WAMAR001")
      {
       if (nPieceB < 1)
        SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

       SetLocalInt(OBJECT_SELF,"PIECEB",nPieceB+1);
      }
    }

   else if (nType==INVENTORY_DISTURB_TYPE_REMOVED)
    {
     if (sTag=="NW_ASHSW001")
      {
       if (nPieceA==1)
        SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

       SetLocalInt(OBJECT_SELF,"PIECEA",nPieceA-1);
      }

     else if (sTag=="NW_WAMAR001")
      {
       if (nPieceB==1)
        SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

       SetLocalInt(OBJECT_SELF,"PIECEB",nPieceB-1);
      }
    }
  }

 else if (nID==2)
  {
   if (nType==INVENTORY_DISTURB_TYPE_ADDED)
    {
     if (sTag=="bodyfgrn001")
      {
       if (nPieceA < 1)
        SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

       SetLocalInt(OBJECT_SELF,"PIECEA",nPieceA+1);
      }

     else if (sTag=="bottle002")
      {
       if (nPieceB < 1)
        SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

       SetLocalInt(OBJECT_SELF,"PIECEB",nPieceB+1);
      }
    }

   else if (nType==INVENTORY_DISTURB_TYPE_REMOVED)
    {
     if (sTag=="bodyfgrn001")
      {
       if (nPieceA==1)
        SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

       SetLocalInt(OBJECT_SELF,"PIECEA",nPieceA-1);
      }

     else if (sTag=="bottle002")
      {
       if (nPieceB==1)
        SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

       SetLocalInt(OBJECT_SELF,"PIECEB",nPieceB-1);
      }
    }
  }

  else if (nID==3)
   {
    if (nType==INVENTORY_DISTURB_TYPE_ADDED)
     {
      if (sTag=="bodyfgrn001")
       {
        if (nPieceA < 1)
         SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

       SetLocalInt(OBJECT_SELF,"PIECEA",nPieceA+1);
      }

      else if (sTag=="bottle003")
       {
        if (nPieceB < 1)
         SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

        SetLocalInt(OBJECT_SELF,"PIECEB",nPieceB+1);
       }
     }

    else if (nType==INVENTORY_DISTURB_TYPE_REMOVED)
     {
      if (sTag=="bodyfgrn001")
       {
        if (nPieceA==1)
         SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

        SetLocalInt(OBJECT_SELF,"PIECEA",nPieceA-1);
       }

      else if (sTag=="bottle003")
       {
        if (nPieceB==1)
         SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

        SetLocalInt(OBJECT_SELF,"PIECEB",nPieceB-1);
       }
     }
   }

 else if (nID==4)
   {
    if (nType==INVENTORY_DISTURB_TYPE_ADDED)
     {
      if (sTag=="bodyfgrn001")
       {
        if (nPieceA < 1)
         SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

        SetLocalInt(OBJECT_SELF,"PIECEA",nPieceA+1);
       }

      else if (sTag=="NW_IT_GEM005")
       {
        if (nPieceB < 1)
         SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

        SetLocalInt(OBJECT_SELF,"PIECEB",nPieceB+1);
       }
     }

    else if (nType==INVENTORY_DISTURB_TYPE_REMOVED)
     {
      if (sTag=="bodyfgrn001")
       {
        if (nPieceA==1)
         SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

        SetLocalInt(OBJECT_SELF,"PIECEA",nPieceA-1);
       }

      else if (sTag=="NW_IT_GEM005")
       {
        if (nPieceB==1)
         SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

        SetLocalInt(OBJECT_SELF,"PIECEB",nPieceB-1);
       }
     }
   }

 else if (nID==5)
   {
    if (nType==INVENTORY_DISTURB_TYPE_ADDED)
     {
      if (sTag=="soulfgrn001")
       {
        if (nPieceA < 1)
         SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

        SetLocalInt(OBJECT_SELF,"PIECEA",nPieceA+1);
       }

      else if (sTag=="NW_IT_GEM005")
       {
        if (nPieceB < 1)
         SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

        SetLocalInt(OBJECT_SELF,"PIECEB",nPieceB+1);
       }
     }

    else if (nType==INVENTORY_DISTURB_TYPE_REMOVED)
     {
      if (sTag=="soulfgrn001")
       {
        if (nPieceA==1)
         SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

        SetLocalInt(OBJECT_SELF,"PIECEA",nPieceA-1);
       }

      else if (sTag=="NW_IT_GEM005")
       {
        if (nPieceB==1)
         SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

        SetLocalInt(OBJECT_SELF,"PIECEB",nPieceB-1);
       }
     }
   }

 else if (nID==6)
   {
    if (nType==INVENTORY_DISTURB_TYPE_ADDED)
     {
      if (sTag=="quiverfgrn001")
       {
        if (nPieceA < 1)
         SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

        SetLocalInt(OBJECT_SELF,"PIECEA",nPieceA+1);
       }

      else if (sTag=="palmfgrn001")
       {
        if (nPieceB < 1)
         SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

        SetLocalInt(OBJECT_SELF,"PIECEB",nPieceB+1);
       }
     }

    else if (nType==INVENTORY_DISTURB_TYPE_REMOVED)
     {
      if (sTag=="quiverfgrn001")
       {
        if (nPieceA==1)
         SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

        SetLocalInt(OBJECT_SELF,"PIECEA",nPieceA-1);
       }

      else if (sTag=="palmfgrn001")
       {
        if (nPieceB==1)
         SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

        SetLocalInt(OBJECT_SELF,"PIECEB",nPieceB-1);
       }
     }
   }

 else if (nID==7)
   {
    if (nType==INVENTORY_DISTURB_TYPE_ADDED)
     {
      if (sTag=="bodyfgrn001")
       {
        if (nPieceA < 1)
         SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

        SetLocalInt(OBJECT_SELF,"PIECEA",nPieceA+1);
       }

      else if (sTag=="bottle001")
       {
        if (nPieceB < 1)
         SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState+1);

        SetLocalInt(OBJECT_SELF,"PIECEB",nPieceB+1);
       }
     }

    else if (nType==INVENTORY_DISTURB_TYPE_REMOVED)
     {
      if (sTag=="bodyfgrn001")
       {
        if (nPieceA==1)
         SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

        SetLocalInt(OBJECT_SELF,"PIECEA",nPieceA-1);
       }

      else if (sTag=="bottle001")
       {
        if (nPieceB==1)
         SetLocalInt(OBJECT_SELF,"PUZZLESTATE",nState-1);

        SetLocalInt(OBJECT_SELF,"PIECEB",nPieceB-1);
       }
     }
   }
}
