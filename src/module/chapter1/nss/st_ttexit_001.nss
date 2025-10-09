void main()
{
 object oExit=GetExitingObject();

 if (!GetIsPC(oExit) && GetTag(oExit)=="sewertroll001")
  {
   SetLocalInt(GetArea(OBJECT_SELF),"TROLLTRAP",FALSE);
  }
}
