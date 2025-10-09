void main()
{
 object oPC=GetLastUsedBy();
 object oDoor=GetNearestObject(OBJECT_TYPE_DOOR);
 string sDoor=GetLocalString(OBJECT_SELF,"MYDOOR");
 string sTag=GetTag(oDoor);

 ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);

 if (GetLocked(oDoor)==TRUE && sDoor==sTag)
  {
   SetLocked(oDoor,FALSE);
   AssignCommand(oDoor,ActionOpenDoor(oDoor));
   SpeakString("You hear a sound in the distance, perhaps of a door opening.");
  }

 else if (sDoor==sTag)
  {
   AssignCommand(oDoor,ActionCloseDoor(oDoor));
   SetLocked(oDoor,TRUE);
   SpeakString("You hear a sound in the distance, perhaps of a door closing.");
  }

 ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
}
