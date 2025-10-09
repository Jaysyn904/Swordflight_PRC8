void main()
{
 object oPC=GetEnteringObject();
 object oArea=GetArea(OBJECT_SELF);

 if (GetIsPC(oPC))
  {
   SetLocalInt(oArea,"TELACTIVEA",TRUE);
   ExecuteScript("s_telcirc001",oArea);
  }
}
