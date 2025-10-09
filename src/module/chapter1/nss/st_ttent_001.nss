void main()
{
 object oEnter=GetEnteringObject();

 if (!GetIsPC(oEnter) && GetTag(oEnter)=="sewertroll001")
  {
   SetLocalInt(GetArea(OBJECT_SELF),"TROLLTRAP",TRUE);
  }
}
