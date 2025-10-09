#include "s_library001"

void main()
{
 object oPC=GetPCSpeaker();
 string sDest=GetLocalString(OBJECT_SELF,"MYJUMP");
 location lDest=GetLocation(GetObjectByTag(sDest));

 FullJump(oPC,lDest);
}
