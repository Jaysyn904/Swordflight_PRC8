// Create wooden stakes when destroying a wooden placeable

void main()
{
 location lSelf=GetLocation(OBJECT_SELF);
 object oArea=GetArea(OBJECT_SELF);
 int nRnd=Random(5)+1;

 if (GetTag(oArea)=="calimdesert001")
  {
   if (nRnd==5)
    {
     CreateObject(OBJECT_TYPE_ITEM,"woodstake001",lSelf);
     CreateObject(OBJECT_TYPE_ITEM,"woodstake001",lSelf);
    }

   else
    {
     CreateObject(OBJECT_TYPE_ITEM,"woodstake001",lSelf);
    }
  }

 else
  {
   switch (nRnd)
    {
     case 1:
      {
       CreateObject(OBJECT_TYPE_ITEM,"woodstake001",lSelf);
       break;
      }

     case 2:
     case 3:
     case 4:
      {
       CreateObject(OBJECT_TYPE_ITEM,"woodstake001",lSelf);
       CreateObject(OBJECT_TYPE_ITEM,"woodstake001",lSelf);
       break;
      }

     case 5:
      {
       CreateObject(OBJECT_TYPE_ITEM,"woodstake001",lSelf);
       CreateObject(OBJECT_TYPE_ITEM,"woodstake001",lSelf);
       CreateObject(OBJECT_TYPE_ITEM,"woodstake001",lSelf);
       break;
      }
    }
   }
    /*int nNumOfStakes = Random(3) + 1 ;
    int i;
    for(i = 1; i <= nNumOfStakes; i++)
    {
        CreateObject(OBJECT_TYPE_ITEM, "q3_woodstake", GetLocation(OBJECT_SELF));
        //CreateItemOnObject("woodenstake", OBJECT_SELF);
    }*/
}
