void main()
{
 object oPC=GetPCSpeaker();
 object oRat=OBJECT_SELF;
 object oJump=GetObjectByTag("wp_ratjump001");
 object oDoor=GetObjectByTag("dr_sewerdoorspc001");

 BlackScreen(oPC);
 FadeFromBlack(oPC,FADE_SPEED_SLOW);
 SendMessageToPC(oPC,"The rat opens the door from the other side.");
 GiveXPToCreature(oPC,50);
 JumpToObject(oJump);
 SetLocked(oDoor,FALSE);
 AssignCommand(oDoor,ActionOpenDoor(oDoor));
 SetLocalInt(oDoor,"PCTALK",1);
 SetLocalInt(GetArea(oRat),"DOORDONE",TRUE);
}
