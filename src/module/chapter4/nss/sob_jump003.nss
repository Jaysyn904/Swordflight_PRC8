#include "s_library001"
void main()
{
 object oPC=GetClickingObject();
 string sTag=GetLocalString(OBJECT_SELF,"MYDEST");
 location lDest=GetLocation(GetObjectByTag(sTag));

 FullJump(oPC,lDest);
}
