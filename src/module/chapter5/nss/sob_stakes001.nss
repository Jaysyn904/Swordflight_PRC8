// Create wooden stakes when destroying a wooden placeable
void main()
{
 location lSelf=GetLocation(OBJECT_SELF);
 int nRnd=Random(7)+1;

 switch (nRnd)
    {
     case 1:
     case 2:
     case 3:
     case 4:
     CreateObject(OBJECT_TYPE_ITEM,"woodstake001",lSelf);
     break;

     case 5:
     case 6:
     CreateObject(OBJECT_TYPE_ITEM,"woodstake001",lSelf);
     CreateObject(OBJECT_TYPE_ITEM,"woodstake001",lSelf);
     break;

     case 7:
     CreateObject(OBJECT_TYPE_ITEM,"woodstake001",lSelf);
     CreateObject(OBJECT_TYPE_ITEM,"woodstake001",lSelf);
     CreateObject(OBJECT_TYPE_ITEM,"woodstake001",lSelf);
     break;
    }

 if (GetTag(OBJECT_SELF)=="pl_stump001")
  {
   CreateObject(OBJECT_TYPE_ITEM,"woodstake001",lSelf);
   CreateObject(OBJECT_TYPE_ITEM,"woodstake001",lSelf);
  }
}
