#include "s_library001"

void main()
{
 object oPC=GetClickingObject();
 object oDoor=GetObjectByTag("ruindoor302");
 location lJump=GetLocation(GetObjectByTag("jumpmark302"));

 if (!GetIsOpen(oDoor))
  {
   AssignCommand(oDoor,ActionOpenDoor(oDoor));
  }

 FullJump(oPC,lJump);
}
