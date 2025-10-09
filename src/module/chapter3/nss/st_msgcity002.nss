void main()
{
 object oPC=GetEnteringObject();

 if (GetIsPC(oPC))
  {
   AssignCommand(oPC,SpeakString("This sewer tunnel continues on before you, but exploration of the city's entire sewer system seems unlikely to be either profitable or pleasant."));
  }
}
