void main()
{
 //object oPC=GetLastUsedBy();
 string sDoor=GetLocalString(OBJECT_SELF,"MYDOOR");
 object oDoor=GetNearestObjectByTag(sDoor);
 int nDist=GetLocalInt(OBJECT_SELF,"DISTANT");

 ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);

 if (GetLocked(oDoor)==TRUE)
  {
   SetLocked(oDoor,FALSE);
   AssignCommand(oDoor,ActionOpenDoor(oDoor));

   if (nDist==TRUE)
    SpeakString("As you operate the lever, you hear in the distance the faint sound of a door opening somewhere.");

   else
    SpeakString("The lever unlocks and opens the door before you.");
  }

 else
  {
   AssignCommand(oDoor,ActionCloseDoor(oDoor));
   SetLocked(oDoor,TRUE);

   if (nDist==TRUE)
    SpeakString("As you operate the lever, you hear in the distance the faint sound of a door closing somewhere.");

   else
    SpeakString("The lever closes and locks the door before you.");
  }

 ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
}
