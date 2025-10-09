void main()
{
 object oPC=GetLastUsedBy();
 string sDoor=GetLocalString(OBJECT_SELF,"MYDOOR");
 object oDoor=GetNearestObjectByTag(sDoor);
 int nDist=GetLocalInt(OBJECT_SELF,"DISTANT");
 float fDist=GetDistanceBetween(OBJECT_SELF,oDoor);
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");
 int nDone=GetLocalInt(OBJECT_SELF,"REWARDDONE");

 ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);

 if (GetLocked(oDoor)==TRUE)
  {
   SetLocked(oDoor,FALSE);
   AssignCommand(oDoor,ActionOpenDoor(oDoor));

   if (fDist > 15.0)
    SpeakString("As you operate the lever, you hear in the distance the sound of a door opening somewhere.");

   else
    SpeakString("The lever unlocks and opens the door before you.");
  }

 else
  {
   AssignCommand(oDoor,ActionCloseDoor(oDoor));
   SetLocked(oDoor,TRUE);

   if (fDist > 15.0)
    SpeakString("As you operate the lever, you hear in the distance the sound of a door closing somewhere.");

   else
    SpeakString("The lever closes and locks the door before you.");
  }

 ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,nXP);
   SetLocalInt(OBJECT_SELF,"REWARDDONE",TRUE);
  }
}
