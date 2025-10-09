void main()
{
 object oPC=GetEnteringObject();
 object oTome=GetObjectByTag("pl_lorebkdwarf001");
 location lTome=GetLocation(oTome);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (GetIsPC(oPC) && nDone==FALSE)
  {
   CreateObject(OBJECT_TYPE_PLACEABLE,"solpurple001",lTome,FALSE,"pl_shaftpurple101");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
