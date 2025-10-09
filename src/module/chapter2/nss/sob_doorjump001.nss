//Use to jump between doors in the same area - Place in OnAreaTransitionClick.
//Use in first door PC will find, so that second is opened (if tag is same as first except for final number being 1 higher).
#include "s_library001"

void main()
{
 object oPC=GetClickingObject();
 string sTag="wp_"+GetTag(OBJECT_SELF);
 location lJump=GetLocation(GetObjectByTag(sTag));
 string sSelf=(GetTag(OBJECT_SELF));
 string sSelfA=GetStringRight(sSelf,1);
 string sSelfB=GetStringLeft(sSelf,GetStringLength(sSelf)-1);
 int nDoor=StringToInt(sSelfA)+1;
 string sDoorB=IntToString(nDoor);
 string sDoor=sSelfB+sDoorB;
 object oDoor=GetObjectByTag(sDoor);


 if (GetIsObjectValid(oDoor) && GetObjectType(oDoor)==OBJECT_TYPE_DOOR
     && !GetIsOpen(oDoor))
  {
   SetLocked(oDoor,FALSE);
   AssignCommand(oDoor,ActionOpenDoor(oDoor));
  }

 FullJump(oPC,lJump);
}
