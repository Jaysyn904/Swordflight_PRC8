void main()
{
 object oPC=GetEnteringObject();
 object oDoorA=GetObjectByTag("dr_htomb001");
 object oDoorB=GetObjectByTag("dr_htomb003");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 AssignCommand(oDoorA,ActionCloseDoor(oDoorA));
 AssignCommand(oDoorB,ActionCloseDoor(oDoorB));
 SetLocked(oDoorA,TRUE);
 SetLocked(oDoorB,TRUE);
 FloatingTextStringOnCreature("The doors of this structure close as you approach.",oPC);
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
