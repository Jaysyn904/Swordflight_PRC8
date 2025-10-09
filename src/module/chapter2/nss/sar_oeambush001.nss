void main()
{
 object oPC=GetEnteringObject();

 if (!GetIsPC(oPC))
  return;

 DelayCommand(3.5,FloatingTextStringOnCreature("You find yourself passing through this rundown section of the city on the way to your destination. You suspect that you should be on your guard here.",oPC));
}
