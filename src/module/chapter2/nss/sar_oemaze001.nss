void main()
{
 object oPC=GetEnteringObject();
 object oDoor=GetObjectByTag("dr_mazeenter001");

 if (!GetIsPC(oPC))
  return;

 if (GetIsOpen(oDoor))
  {
   AssignCommand(oDoor,ActionCloseDoor(oDoor));
   SetLocked(oDoor,TRUE);
  }
}
