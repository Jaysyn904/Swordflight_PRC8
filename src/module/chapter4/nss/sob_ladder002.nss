#include "s_library001"

void main()
{
 object oPC=GetLastUsedBy();
 string sTag="wp_"+GetTag(OBJECT_SELF);
 object oDest=GetObjectByTag(sTag);
 location lDest=GetLocation(oDest);
 string sSpawn=GetLocalString(OBJECT_SELF,"MYSPAWN");

 CreateObject(OBJECT_TYPE_PLACEABLE,sSpawn,lDest);
 SetMapPinEnabled(oDest,1);
 FullJump(oPC,lDest);
}
