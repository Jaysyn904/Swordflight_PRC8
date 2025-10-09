void main()
{
 object oPC=GetEnteringObject();

 if (GetIsPC(oPC))
  {
   AssignCommand(oPC,SpeakString("This series of caverns and tunnels continues, but you have a mission to complete and decide it would be unwise to aimlessly wander the dangerous Underdark at this time."));
  }
}
