void main()
{
 object oPC=GetLastUsedBy();
 object oDoorA=GetNearestObjectByTag("dr_sewerdoor109");
 object oDoorB=GetNearestObjectByTag("dr_sewerdoor110");
 object oDoor=GetNearestObject(OBJECT_TYPE_DOOR);
 int nRepair=GetLocalInt(OBJECT_SELF,"REPAIR");

 if (GetIsPC(oPC) && nRepair==FALSE)
  {
   ActionStartConversation(oPC);
  }

 else if (GetIsPC(oPC) && GetLocked(oDoor)==TRUE)
  {
   ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
   SetLocked(oDoorA,FALSE);
   SetLocked(oDoorB,FALSE);
   AssignCommand(oDoorA,ActionOpenDoor(oDoorA));
   AssignCommand(oDoorB,ActionOpenDoor(oDoorB));
   SpeakString("The lever unlocks and opens the doors to this room.");
   ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
  }

 else if (GetIsPC(oPC))
  {
   ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
   AssignCommand(oDoorA,ActionCloseDoor(oDoorA));
   AssignCommand(oDoorB,ActionCloseDoor(oDoorB));
   SetLocked(oDoorA,TRUE);
   SetLocked(oDoorB,TRUE);
   SpeakString("The lever closes and locks the doors to this room.");
   ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
  }
}
