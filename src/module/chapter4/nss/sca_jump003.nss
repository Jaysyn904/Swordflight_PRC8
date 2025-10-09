#include "s_library001"
void main()
{
 object oPC=GetPCSpeaker();
 string sDest=GetLocalString(OBJECT_SELF,"MYJUMP");
 object oDest=GetObjectByTag(sDest);
 location lDest=GetLocation(oDest);

 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 FullJump(oPC,lDest);
}
