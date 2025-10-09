#include "s_library001"
void main()
{
 object oPC=GetPCSpeaker();
 string sDest=GetLocalString(OBJECT_SELF,"MYJUMP2");
 object oDest=GetObjectByTag(sDest);
 location lDest=GetLocation(oDest);

 FullJump(oPC,lDest);
}
