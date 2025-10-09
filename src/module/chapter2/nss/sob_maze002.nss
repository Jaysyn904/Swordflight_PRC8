#include "s_library001"

void main()
{
 object oPC=GetClickingObject();
 location lJump=GetLocation(GetObjectByTag("wp_mazeentrance002"));

 if (GetIsPC(oPC))
  {
   FullJump(oPC,lJump);
   DelayCommand(1.5,FloatingTextStringOnCreature("You enter the maze through a secret door which promptly seals shut behind you.",oPC));
   DelayCommand(2.5,FloatingTextStringOnCreature("You will have to complete the course to get out.",oPC));
  }
}
