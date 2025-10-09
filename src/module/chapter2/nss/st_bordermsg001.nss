void main()
{
 object oPC=GetEnteringObject();

 if (GetIsPC(oPC))
  {
   AssignCommand(oPC,SpeakString("The sea is large and doubtless contains much worth exploring, but you have limited time and business in the other direction."));
  }
}
