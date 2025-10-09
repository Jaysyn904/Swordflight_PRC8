void main()
{
 object oPC=GetEnteringObject();

 if (GetIsPC(oPC))
  {
   AssignCommand(oPC,SpeakString("This is the exit from the sewers through which you traveled to get to this dock. There is no good reason to go back that way."));
  }
}
