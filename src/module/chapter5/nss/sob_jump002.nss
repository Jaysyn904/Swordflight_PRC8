#include "s_library001"
void main()
{
 object oPC=GetClickingObject();
 string sTag="wp_"+GetTag(OBJECT_SELF);
 location lDest=GetLocation(GetObjectByTag(sTag));
 string sDoor=GetLocalString(OBJECT_SELF,"OTHERDOOR");
 object oDoor=GetObjectByTag(sDoor);

 if (GetIsObjectValid(oDoor) && GetObjectType(oDoor)==OBJECT_TYPE_DOOR
     && !GetIsOpen(oDoor))
  {
   SetLocked(oDoor,FALSE);
   AssignCommand(oDoor,ActionOpenDoor(oDoor));
  }

 FullJump(oPC,lDest);
}
