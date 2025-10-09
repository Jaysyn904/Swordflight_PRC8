#include "NW_I0_GENERIC"

void main()
{
 int nSit=GetLocalInt(OBJECT_SELF,"SITTER");
 string sChair=GetLocalString(OBJECT_SELF,"MYCHAIR");
 object oChair=GetNearestObjectByTag(sChair);

 if (nSit==TRUE)
  {
   ActionSit(oChair);
  }

 else
  {
   WalkWayPoints();
  }
}
