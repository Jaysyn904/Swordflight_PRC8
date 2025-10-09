#include "s_library001"
void main()
{
 object oPC=GetPCSpeaker();
 location lDest=GetLocalLocation(OBJECT_SELF,"MYJUMP");

 FullJump(oPC,lDest);
}
