void main()
{
 object oDoorA=GetObjectByTag("dr_clrquest008");
 object oDoorB=GetObjectByTag("dr_clrquest009");
 object oDoorC=GetObjectByTag("dr_clrquest010");
 object oDoorD=GetObjectByTag("dr_clrquest011");

 ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
 SetLocked(oDoorA,FALSE);
 SetLocked(oDoorB,FALSE);
 SetLocked(oDoorC,FALSE);
 SetLocked(oDoorD,FALSE);
 AssignCommand(oDoorA,ActionOpenDoor(oDoorA));
 AssignCommand(oDoorB,ActionOpenDoor(oDoorB));
 AssignCommand(oDoorC,ActionOpenDoor(oDoorC));
 AssignCommand(oDoorD,ActionOpenDoor(oDoorD));
 ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
