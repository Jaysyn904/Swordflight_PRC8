void main()
{
 object oPC=GetPCSpeaker();
 int nStone=GetLocalInt(OBJECT_SELF,"RIGHT");

 switch (nStone)
  {
   case 1:
   CreateItemOnObject("bluestone001",oPC);
   SetLocalInt(OBJECT_SELF,"RIGHT",0);
   break;

   case 2:
   CreateItemOnObject("redstone001",oPC);
   SetLocalInt(OBJECT_SELF,"RIGHT",0);
   break;

   case 3:
   CreateItemOnObject("yellowstone001",oPC);
   SetLocalInt(OBJECT_SELF,"RIGHT",0);
   break;
  }
}
