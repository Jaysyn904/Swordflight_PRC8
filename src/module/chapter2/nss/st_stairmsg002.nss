void main()
{
 object oPC=GetEnteringObject();

 if (GetIsPC(oPC))
  {
   AssignCommand(oPC,SpeakString("This staircase has collapsed. Ironically enough, the headquarters of the Consuming Fire Order is far from fireproof."));
  }
}
