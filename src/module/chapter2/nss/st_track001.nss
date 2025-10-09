void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 AssignCommand(oPC,SpeakString("You notice some tracks on the ground here."));
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
