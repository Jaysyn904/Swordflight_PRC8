void main()
{
 object oPC=GetEnteringObject();

 if (GetIsPC(oPC))
  {
   AssignCommand(oPC,SpeakString("The path before you continues up into the mountains, but it seems likely that your current quest requires you to go in the other direction."));
  }
}
