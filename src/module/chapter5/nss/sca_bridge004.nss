#include "s_library001"

void main()
{
 object oPC=GetPCSpeaker();
 object oJump=GetObjectByTag("wp_brkbridge001");
 location lJump=GetLocation(oJump);

 FullJump(oPC,lJump);
 //AssignCommand(oPC,JumpToLocation(lJump));
 DelayCommand(0.5,FloatingTextStringOnCreature("You have returned to the original side of the bridge.",oPC));
}
