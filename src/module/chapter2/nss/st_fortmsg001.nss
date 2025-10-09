void main()
{
 object oPC=GetEnteringObject();
 int nQuest=GetLocalInt(GetModule(),"MMORCQUEST");

 if (nQuest==2 && GetIsPC(oPC))
  {
   AssignCommand(oPC,SpeakString("Looking towards the fort, you see fewer orcs around it than were present previously. Perhaps you have weakened the besiegers sufficiently to directly assail their main strength."));
  }
}
