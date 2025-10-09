void main()
{
 object oPC=GetEnteringObject();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_pirate");

 if (!GetIsPC(oPC))
  return;

 if (nQuest < 4)
  {
   AssignCommand(oPC,SpeakString("You have been tasked with clearing the north side of the island while the rest of the crew assails the south. It would not be consistent with that mission to head further south while tasks remain to be done on the north."));
  }
}
