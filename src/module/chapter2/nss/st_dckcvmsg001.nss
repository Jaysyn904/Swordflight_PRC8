void main()
{
 object oPC=GetEnteringObject();

 if (GetIsPC(oPC))
  {
   AssignCommand(oPC,SpeakString("A statue of a shark has been set up here, perhaps an idol, as it is said the Sahuagin conceive their deity in the form of a shark."));
   DestroyObject(OBJECT_SELF,0.3);
  }
}
