void main()
{
 object oPC=GetExitingObject();
 object oArea=GetArea(OBJECT_SELF);

 if (GetIsPC(oPC))
  SetLocalInt(oArea,"TELACTIVEA",FALSE);
}
