void main()
{
 object oPC=GetClickingObject();
 int nCheck=GetLocalInt(GetArea(OBJECT_SELF),"TRANSPORTREADY");

 if (!GetIsPC(oPC))
  return;

 if (nCheck==FALSE)
  {
   SpeakString("The magical transportation device does not seem to do anything. Perhaps you need to adjust the nearby controls first.");
  }

 else
  {
   AssignCommand(oPC,PlaySound("as_mg_telepout1"));
   DelayCommand(3.0,AssignCommand(oPC,PlaySound("as_mg_telepin1")));
   ExecuteScript("nw_g0_transition",OBJECT_SELF);
  }
}
