void main()
{
 int nRight=GetLocalInt(OBJECT_SELF,"RIGHT");
 int nLeft=GetLocalInt(OBJECT_SELF,"LEFT");

 switch (nRight)
  {
   case 0:
   SetCustomToken(66105,"non-existent");
   break;

   case 1:
   SetCustomToken(66105,"blue");
   break;

   case 2:
   SetCustomToken(66105,"red");
   break;

   case 3:
   SetCustomToken(66105,"yellow");
   break;
  }

 switch (nLeft)
  {
   case 0:
   SetCustomToken(66106,"non-existent");
   break;

   case 1:
   SetCustomToken(66106,"blue");
   break;

   case 2:
   SetCustomToken(66106,"red");
   break;

   case 3:
   SetCustomToken(66106,"yellow");
   break;
  }
}
