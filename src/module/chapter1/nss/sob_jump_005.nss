#include "s_library001"

void main()
{
 object oPC=GetClickingObject();
 object oDoor=GetObjectByTag("ruindoor305");
 location lJump=GetLocation(GetObjectByTag("jumpmark305"));

 if (!GetIsOpen(oDoor))
  {
   AssignCommand(oDoor,ActionOpenDoor(oDoor));
  }

 FullJump(oPC,lJump);
}
