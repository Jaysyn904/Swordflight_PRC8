void main()
{
 object oPC=GetEnteringObject();

 if (GetIsPC(oPC))
  {
   AssignCommand(oPC,SpeakString("From here you can see the fort in the distance, and below you the ground in front of the caves you recently traversed."));
  }
}
