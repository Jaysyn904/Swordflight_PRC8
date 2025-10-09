#include "s_library001"

void main()
{
 object oPC=GetPCSpeaker();
 object oArea=GetArea(OBJECT_SELF);
 object oDeviceA=GetObjectByTag("pl_transmech002");
 object oDeviceB=GetObjectByTag("pl_transmech003");
 object oDoor=GetObjectByTag("dr_alhoon003");

 MakeIndestructible(oDoor);
 AssignCommand(oDeviceA,ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE));
 AssignCommand(oDeviceB,ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE));
 GiveXPToCreature(oPC,75);
 SetLocalInt(oArea,"TRANSPORTREADY",TRUE);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
