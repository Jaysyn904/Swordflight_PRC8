void main()
{
 object oPC=GetEnteringObject();

 if (GetIsPC(oPC))
  {
   AssignCommand(oPC,SpeakString("Calimport is a large city, and you see the street heading off into the distance. You have business at the inn, however, and it would not do to stray too far from it."));
  }
}
