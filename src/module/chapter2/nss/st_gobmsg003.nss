void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nDone==TRUE)
  return;

 if (GetIsPC(oPC))
  {
   AssignCommand(oPC,SpeakString("The section of moat before this part of the fortress appears to have silted up over the years and is quite traversible."));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
