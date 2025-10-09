//Use to jump between doors in the same area - Place in OnAreaTransitionClick.
//Does not open other door - Use in second door.
#include "s_library001"

void main()
{
 object oPC=GetClickingObject();
 string sTag="wp_"+GetTag(OBJECT_SELF);
 location lJump=GetLocation(GetObjectByTag(sTag));

 FullJump(oPC,lJump);
 DelayCommand(1.5,FloatingTextStringOnCreature("Before you, a winding path spirals upward into the mountain.",oPC));
}
