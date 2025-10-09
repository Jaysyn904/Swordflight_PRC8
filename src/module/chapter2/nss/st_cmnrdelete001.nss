void main()
{
 object oEnter=GetEnteringObject();

 if (GetTag(oEnter)=="commoner010")
  {
   DestroyObject(oEnter);
   SetLocalInt(GetModule(),"TRAVELERSPAWN",FALSE);
  }
}
