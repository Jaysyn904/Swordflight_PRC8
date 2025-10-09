//Sit at end of conversation, if proper chair exists.

#include "NW_I0_GENERIC"

void main()
{
 string sChair=GetLocalString(OBJECT_SELF,"MYCHAIR");
 object oChair=GetNearestObjectByTag(sChair);

 if (GetIsObjectValid(oChair))
  ActionSit(oChair);

 else
  WalkWayPoints();
}
