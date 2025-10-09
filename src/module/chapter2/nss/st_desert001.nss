void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 AssignCommand(oPC,SpeakString("You see that even in the desert a few hardy plants find a way to grow."));
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
