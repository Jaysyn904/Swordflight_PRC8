void main()
{
 //object oPC=GetLastUsedBy();
 string sDoorA=GetLocalString(OBJECT_SELF,"MYDOOR1");
 string sDoorB=GetLocalString(OBJECT_SELF,"MYDOOR2");
 object oDoorA=GetNearestObjectByTag(sDoorA);
 object oDoorB=GetNearestObjectByTag(sDoorB);

 ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);

 if (GetLocked(oDoorA)==TRUE)
  {
   SetLocked(oDoorA,FALSE);
   AssignCommand(oDoorA,ActionOpenDoor(oDoorA));
   SetLocked(oDoorB,FALSE);
   AssignCommand(oDoorB,ActionOpenDoor(oDoorB));
   SpeakString("The lever unlocks and opens the door before you.");
  }

 else
  {
   AssignCommand(oDoorA,ActionCloseDoor(oDoorA));
   SetLocked(oDoorA,TRUE);
   AssignCommand(oDoorB,ActionCloseDoor(oDoorB));
   SetLocked(oDoorB,TRUE);
   SpeakString("The lever closes and locks the door before you.");
  }

 ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
}
