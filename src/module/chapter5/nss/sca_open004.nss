void main()
{
 object oPC=GetPCSpeaker();
 object oDoorA=GetObjectByTag("dr_clrquest008");
 object oDoorB=GetObjectByTag("dr_clrquest009");
 object oDoorC=GetObjectByTag("dr_clrquest010");
 object oDoorD=GetObjectByTag("dr_clrquest011");
 object oRunA=GetObjectByTag("prisoner101");
 object oRunB=GetObjectByTag("prisoner102");
 object oRunC=GetObjectByTag("prisoner103");
 object oRunD=GetObjectByTag("prisoner104");
 object oMove=GetObjectByTag("wp_prisoner001");
 object oLvrB=GetObjectByTag("pl_clrquest002");

 ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
 SetLocked(oDoorA,FALSE);
 SetLocked(oDoorB,FALSE);
 SetLocked(oDoorC,FALSE);
 SetLocked(oDoorD,FALSE);
 AssignCommand(oDoorA,ActionOpenDoor(oDoorA));
 AssignCommand(oDoorB,ActionOpenDoor(oDoorB));
 AssignCommand(oDoorC,ActionOpenDoor(oDoorC));
 AssignCommand(oDoorD,ActionOpenDoor(oDoorD));
 SetLocalInt(oRunA,"PCTALK",1);
 SetLocalInt(oRunB,"PCTALK",1);
 SetLocalInt(oRunC,"PCTALK",1);
 SetLocalInt(oRunD,"PCTALK",1);
 AssignCommand(oRunA,SpeakString("We're free! Let's get out of here."));
 AssignCommand(oRunA,ActionMoveToObject(oMove,TRUE));
 AssignCommand(oRunB,ActionMoveToObject(oMove,TRUE));
 AssignCommand(oRunC,ActionMoveToObject(oMove,TRUE));
 AssignCommand(oRunD,ActionMoveToObject(oMove,TRUE));
 DestroyObject(oRunA,8.0);
 DestroyObject(oRunB,8.0);
 DestroyObject(oRunC,8.0);
 DestroyObject(oRunD,8.0);
 GiveXPToCreature(oPC,200);
 ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 SetLocalInt(oLvrB,"PCTALK",1);
}
