void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (GetIsPC(oPC) && nDone==FALSE)
  {
   AssignCommand(oPC,SpeakString("It appears no one is home at the moment."));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
