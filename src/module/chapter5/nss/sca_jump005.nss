#include "s_library001"
void main()
{
 object oPC=GetPCSpeaker();
 string sDest=GetLocalString(OBJECT_SELF,"MYJUMP");
 object oDest=GetObjectByTag(sDest);
 location lDest=GetLocation(oDest);
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");

 FullJump(oPC,lDest);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
