void main()
{
 object oPC=GetEnteringObject();

 if (GetIsPC(oPC))
  {
   AssignCommand(oPC,SpeakString("The wastes of the Calim Desert stretch out before you."));
  }
}
