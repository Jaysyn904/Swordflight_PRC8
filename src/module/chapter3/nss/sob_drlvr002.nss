void main()
{
 //object oPC=GetLastUsedBy();
 string sDoor=GetLocalString(OBJECT_SELF,"MYDOOR");
 object oDoor=GetNearestObjectByTag(sDoor);



 if (GetLocked(oDoor)==TRUE)
  {
   ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
   SetLocked(oDoor,FALSE);
   AssignCommand(oDoor,ActionOpenDoor(oDoor));
   SpeakString("The lever clicks into place, presumably unlocking a door located elsewhere.");
   ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
  }

 else
  SpeakString("There is nothing more that need be done with this lever.");

 /*else
  {
   AssignCommand(oDoor,ActionCloseDoor(oDoor));
   SetLocked(oDoor,TRUE);
   SpeakString("The lever closes and locks the door before you.");
  }*/
}
