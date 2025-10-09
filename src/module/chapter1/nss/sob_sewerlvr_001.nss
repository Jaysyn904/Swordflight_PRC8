void main()
{
 object oPC=GetLastUsedBy();
 object oDoorA=GetNearestObjectByTag("sewerdoor003");
 object oDoorB=GetNearestObjectByTag("sewerdoor004");
 object oDoor=GetNearestObject(OBJECT_TYPE_DOOR);
 object oArea=GetArea(OBJECT_SELF);
 object oTroll=GetObjectByTag("sewertroll001");
 int nTroll=GetLocalInt(oArea,"TROLLTRAP");
 int nDone=GetLocalInt(oArea,"TRAPDONE");

 ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);

 if (GetLocked(oDoor)==TRUE)
  {
   SetLocked(oDoorA,FALSE);
   SetLocked(oDoorB,FALSE);
   AssignCommand(oDoorA,ActionOpenDoor(oDoorA));
   AssignCommand(oDoorB,ActionOpenDoor(oDoorB));
   SpeakString("The lever unlocks and opens the doors to the room before you.");
  }

 else
  {
   AssignCommand(oDoorA,ActionCloseDoor(oDoorA));
   AssignCommand(oDoorB,ActionCloseDoor(oDoorB));
   SetLocked(oDoorA,TRUE);
   SetLocked(oDoorB,TRUE);
   SpeakString("The lever closes and locks the doors to the room before you.");

   if (GetIsPC(oPC)&& nTroll==TRUE && nDone==FALSE)
    {
     AssignCommand(oTroll,ClearAllActions());
     SpeakString("You have trapped the Sewer Troll.");
     GiveXPToCreature(oPC,100);
     SetLocalInt(oArea,"TRAPDONE",TRUE);
    }
  }

 ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
}
