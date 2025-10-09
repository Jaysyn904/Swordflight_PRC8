void main()
{
 object oPC=GetEnteringObject();

 if (GetIsPC(oPC))
  {
   AssignCommand(oPC,SpeakString("The city of Calimport stretches out before you, but for now at least your path lies in the other direction: out to sea."));
  }
}
