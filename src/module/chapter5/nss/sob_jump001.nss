#include "s_library001"
void main()
{
 object oPC=GetClickingObject();
 string sTag="wp_"+GetTag(OBJECT_SELF);
 location lDest=GetLocation(GetObjectByTag(sTag));

 FullJump(oPC,lDest);
}
