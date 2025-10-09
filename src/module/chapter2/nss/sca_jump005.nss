//Jumps PC in conversation to an object whose tag is stored on object he is conversing with.

#include "s_library001"
void main()
{
 object oPC=GetPCSpeaker();
 string sJump=GetLocalString(OBJECT_SELF,"MYJUMP");
 location lJump=GetLocation(GetObjectByTag(sJump));

 FullJump(oPC,lJump);
 GiveXPToCreature(oPC,75);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
