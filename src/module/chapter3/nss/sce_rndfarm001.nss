#include "NW_I0_GENERIC"

void main()
{
 object oMove=GetObjectByTag("wp_thorl004");
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nTalk==3)
  ActionMoveToObject(oMove);


 WalkWayPoints();
}
