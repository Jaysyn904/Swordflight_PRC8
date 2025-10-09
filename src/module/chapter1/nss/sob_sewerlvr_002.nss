void main()
{
 object oPC=GetLastUsedBy();
 //object oDoor=GetNearestObjectByTag("sewerdoor005");
 object oDoor=GetNearestObject(OBJECT_TYPE_DOOR);
 string sDoor=GetStringLeft(GetTag(oDoor),9);


 ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);

 if (GetLocked(oDoor)==TRUE && sDoor=="sewerdoor")
  {
   SetLocked(oDoor,FALSE);
   AssignCommand(oDoor,ActionOpenDoor(oDoor));
   SpeakString("The lever unlocks and opens the door before you.");
  }

 else if (sDoor=="sewerdoor")
  {
   AssignCommand(oDoor,ActionCloseDoor(oDoor));
   SetLocked(oDoor,TRUE);
   SpeakString("The lever closes and locks the door before you.");
  }

 ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
}
