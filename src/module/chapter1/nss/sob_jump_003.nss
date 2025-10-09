#include "s_library001"

void main()
{
 object oPC=GetClickingObject();
 object oDoor=GetObjectByTag("ruindoor303");
 location lJump=GetLocation(GetObjectByTag("jumpmark303"));

 if (!GetIsOpen(oDoor))
  {
   AssignCommand(oDoor,ActionOpenDoor(oDoor));
  }

 FullJump(oPC,lJump);
}
