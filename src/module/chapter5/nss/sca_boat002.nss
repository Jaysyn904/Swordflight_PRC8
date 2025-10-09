#include "s_library001"

void main()
{
 object oPC=GetPCSpeaker();
 object oArea=GetArea(OBJECT_SELF);
 int nDone=GetLocalInt(oArea,"BOATDONEONCE");

 SendMessageToPC(oPC,"You have found a boat that might prove useful.");
 GiveXPToCreature(oPC,50);
 SetLocalInt(oArea,"BOATDONEONCE",TRUE);
}
