void main()
{
 object oPC=GetPCSpeaker();
 object oDoor=GetObjectByTag("dr_mflayer052");

 PlaySound("gui_picklockopen");
 SetLocked(oDoor,FALSE);
 AssignCommand(oDoor,ActionOpenDoor(oDoor));
 SetLocalInt(OBJECT_SELF,"DONEA",TRUE);
 SendMessageToPC(oPC,"You have opened an important door on the level below.");
 GiveXPToCreature(oPC,150);
}
