void main()
{
 object oPC=GetExitingObject();

 if (GetIsPC(oPC))
  {
   SetLocalInt(OBJECT_SELF,"PCHERE",FALSE);
  }
}
