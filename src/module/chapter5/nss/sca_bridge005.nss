#include "s_library001"

void main()
{
 object oPC=GetPCSpeaker();
 object oJump=GetObjectByTag("wp_brkbridge002");
 location lJump=GetLocation(oJump);

 JumpToLocation(lJump);
 DelayCommand(0.5,FloatingTextStringOnCreature("You have climbed back up to the bridge from which you fell.",oPC));
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
