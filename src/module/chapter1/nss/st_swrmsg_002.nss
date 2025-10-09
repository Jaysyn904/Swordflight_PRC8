void main()
{
 object oPC=GetEnteringObject();

 if (GetIsPC(oPC))
  {
   AssignCommand(oPC,SpeakString("This bridge is broken, preventing exploration in this direction. The Calimport sewers could perhaps be better maintained than they are."));
  }
}
