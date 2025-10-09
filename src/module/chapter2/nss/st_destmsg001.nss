void main()
{
 object oPC=GetEnteringObject();

 if (GetIsPC(oPC))
  {
   AssignCommand(oPC,SpeakString("The structure beyond this door is burning and collapsing. Ironically enough, the headquarters of the Consuming Fire Order is far from fireproof."));
  }
}
