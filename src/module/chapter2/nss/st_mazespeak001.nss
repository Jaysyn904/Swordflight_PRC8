void main()
{
 object oPC=GetEnteringObject();

 if (GetIsPC(oPC) && GetLocalInt(OBJECT_SELF,"ONCEDONE")==FALSE)
  {
   FloatingTextStringOnCreature("There is no apparent way to proceed. You must search the wall before you carefully.",oPC);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
