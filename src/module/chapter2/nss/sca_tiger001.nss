void main()
{
 object oPC=GetPCSpeaker();
 object oTiger=OBJECT_SELF;
 object oJump=GetObjectByTag("wp_tigerpoint001");
 object oDoor=GetObjectByTag("dr_ship103");

 BlackScreen(oPC);
 AssignCommand(oTiger,JumpToObject(oJump));
 AssignCommand(oDoor,ActionCloseDoor(oDoor));
 SetLocked(oDoor,TRUE);
 GiveXPToCreature(oPC,50);
 SetLocalInt(oTiger,"PCTALK",1);
 FadeFromBlack(oPC,FADE_SPEED_SLOW);
}
