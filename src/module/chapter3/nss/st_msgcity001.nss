void main()
{
 object oPC=GetEnteringObject();

 if (GetIsPC(oPC))
  {
   AssignCommand(oPC,SpeakString("A street stretches out before you, but you have quests that must be accomplished and lack time to explore the entire city."));
  }
}
