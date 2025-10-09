void main()
{
 object oPC=GetEnteringObject();

 if (GetIsPC(oPC))
  {
   AssignCommand(oPC,SpeakString("It appears this mining tunnel once extended further, but has collapsed."));
  }
}
