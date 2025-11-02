#include "s_library001"
void main()
{
 object oPC=GetClickingObject();
 string sTag=GetTag(OBJECT_SELF);
 string sDest="wp_"+sTag;
 object oDest=GetObjectByTag(sDest);
 location lDest=GetLocation(oDest);
 object oDoorOther=GetNearestObject(OBJECT_TYPE_DOOR,oDest);

 FullJump(oPC,lDest);

 if (!GetIsOpen(oDoorOther))
  AssignCommand(oDoorOther,ActionOpenDoor(oDoorOther));
}
