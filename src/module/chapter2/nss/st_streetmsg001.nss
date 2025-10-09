void main()
{
 object oPC=GetEnteringObject();

 if (GetIsPC(oPC))
  {
   AssignCommand(oPC,SpeakString("More merchants and shops can be found down this road, but they appear to be selling conventional goods rather than adventuring gear."));
  }
}
