#include "s_library001"

void main()
{
 object oPC=GetClickingObject();
 object oDoor=GetObjectByTag("ruindoor304");
 location lJump=GetLocation(GetObjectByTag("jumpmark304"));

 if (!GetIsOpen(oDoor))
  {
   AssignCommand(oDoor,ActionOpenDoor(oDoor));
  }

 FullJump(oPC,lJump);
}
