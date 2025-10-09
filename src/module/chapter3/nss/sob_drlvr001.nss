void main()
{
 //object oPC=GetLastUsedBy();
 string sDoor=GetLocalString(OBJECT_SELF,"MYDOOR");
 object oDoor=GetNearestObjectByTag(sDoor);

 ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);

 if (GetLocked(oDoor)==TRUE)
  {
   SetLocked(oDoor,FALSE);
   AssignCommand(oDoor,ActionOpenDoor(oDoor));
   SpeakString("The lever unlocks and opens the door before you.");
  }

 else
  {
   AssignCommand(oDoor,ActionCloseDoor(oDoor));
   SetLocked(oDoor,TRUE);
   SpeakString("The lever closes and locks the door before you.");
  }

 ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
}
