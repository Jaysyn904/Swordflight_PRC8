void main()
{
 object oPC=GetEnteringObject();

 if (GetIsPC(oPC))
  {
   AssignCommand(oPC,SpeakString("You cannot go beyond this burning door either. I hope you are not shocked and disappointed."));
  }
}
