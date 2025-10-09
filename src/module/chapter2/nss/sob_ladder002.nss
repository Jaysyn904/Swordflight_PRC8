//#include "x0_i0_secret"
#include "s_library001"

void main()
{
 string sTag=GetTag(OBJECT_SELF);
 object oPC=GetLastUsedBy();
 location lDest=GetLocation(GetObjectByTag("DST_"+sTag));

 FullJump(oPC,lDest);

 /*
 string sTDoor=GetLocalString(OBJECT_SELF,"TDOOR");
 object oTDoor=GetObjectByTag(sTDoor);
 SetLocked(oTDoor,FALSE);
 if (!GetIsSecretItemOpen(oTDoor))
  {
   AssignCommand(oTDoor,ActionPlayAnimation(ANIMATION_PLACEABLE_OPEN));
   SetIsSecretItemOpen(oTDoor,TRUE);
  }*/
}
