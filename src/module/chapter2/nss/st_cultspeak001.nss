void main()
{
 object oPC=GetEnteringObject();
 int nActive=GetLocalInt(GetArea(OBJECT_SELF),"PUZZLESTATE");

 if (GetIsPC(oPC) && nActive < 4)
  {
   AssignCommand(oPC,SpeakString("Some invisible field of force prevents you from moving further."));
  }
}
