#include "s_library001"

void main()
{
 object oPC=GetPCSpeaker();
 string sDest=GetLocalString(OBJECT_SELF,"MYJUMP");
 object oDest=GetObjectByTag(sDest);
 location lDest=GetLocation(oDest);
 object oArea=GetArea(OBJECT_SELF);

 SetLocalInt(OBJECT_SELF,"PCTALK",2);
 SetLocalFloat(GetModule(),"MAINQUEST",1.5);
 ExecuteScript("s_goblin001",oArea);
 FullJump(oPC,lDest);
}
