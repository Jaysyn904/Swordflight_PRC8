void main()
{
 object oPC=GetPCSpeaker();
 object oDoorA=GetNearestObjectByTag("dr_sewerdoor109");
 object oDoorB=GetNearestObjectByTag("dr_sewerdoor110");
 object oDoor=GetNearestObject(OBJECT_TYPE_DOOR);
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 int nPenalty=nTry * 25;
 int nXP=225-nPenalty;

 if (nXP < 50)
  {
   nXP=50;
  }

 ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
 SetLocked(oDoorA,FALSE);
 SetLocked(oDoorB,FALSE);
 AssignCommand(oDoorA,ActionOpenDoor(oDoorA));
 AssignCommand(oDoorB,ActionOpenDoor(oDoorB));
 SpeakString("The lever unlocks and opens the doors to this room.");
 ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
 SetLocalInt(GetArea(OBJECT_SELF),"RATTRAP",3);
 SetLocalInt(OBJECT_SELF,"REPAIR",TRUE);
 GiveXPToCreature(oPC,nXP);
}
