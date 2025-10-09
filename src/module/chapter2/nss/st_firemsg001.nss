void main()
{
 object oPC=GetEnteringObject();

 if (GetIsPC(oPC))
  {
   AssignCommand(oPC,SpeakString("This doorway appears to lead down into the surrounding pool of lava. A fire elemental might come and go through it, but you should not."));
  }
}
