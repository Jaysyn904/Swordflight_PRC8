void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (GetIsPC(oPC) && nDone==FALSE)
  {
   AssignCommand(oPC,SpeakString("Parts used in the construction of golems litter the floor here."));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
