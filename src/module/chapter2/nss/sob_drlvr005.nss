void main()
{
 object oPC=GetLastUsedBy();
 object oDoor=GetNearestObject(OBJECT_TYPE_DOOR);
 string sDoor=GetStringLeft(GetTag(oDoor),12);
 int nRepair=GetLocalInt(OBJECT_SELF,"REPAIR");

 if (nRepair==TRUE)
  {
   ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);

   if (GetLocked(oDoor)==TRUE && sDoor=="dr_sewerdoor")
    {
     SetLocked(oDoor,FALSE);
     AssignCommand(oDoor,ActionOpenDoor(oDoor));
     SpeakString("The lever unlocks and opens the door before you.");
    }

   else if (sDoor=="dr_sewerdoor")
    {
     AssignCommand(oDoor,ActionCloseDoor(oDoor));
     SetLocked(oDoor,TRUE);
     SpeakString("The lever closes and locks the door before you.");
    }

   ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
  }

 else if (!IsInConversation(OBJECT_SELF))
  {
   ActionStartConversation(oPC);
  }
}
