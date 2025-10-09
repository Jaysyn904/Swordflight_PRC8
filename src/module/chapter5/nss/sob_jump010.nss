#include "s_library001"
void main()
{
 object oPC=GetClickingObject();
 string sTag="wp_"+GetTag(OBJECT_SELF);
 object oDest=GetObjectByTag(sTag);
 location lDest=GetLocation(oDest);
 object oDoor=GetNearestObject(OBJECT_TYPE_DOOR,oDest);

 FullJump(oPC,lDest);
 DelayCommand(2.5,FloatingTextStringOnCreature("Bizarrely, going through this door takes you to a location apparently not adjacent to it. Apparently you cannot rely on three-dimensional logic to apply in extra-planar realms.",oPC));

 if (!GetIsOpen(oDoor))
  AssignCommand(oDoor,ActionOpenDoor(oDoor));
}
