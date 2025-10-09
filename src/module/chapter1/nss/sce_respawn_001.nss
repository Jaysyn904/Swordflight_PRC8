void main()
{
 if (GetLocalInt(GetModule(),"ZARPLOT") != 2)
  {
   SetLocalInt(OBJECT_SELF,"SETTOGO",TRUE);
  }
}
