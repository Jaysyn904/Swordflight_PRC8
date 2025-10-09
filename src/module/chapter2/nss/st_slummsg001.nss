void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (GetIsPC(oPC) && nDone==FALSE)
  {
   AssignCommand(oPC,SpeakString("This house seems to be long-abandoned and ignored. Likely you could rest here without being disturbed."));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
