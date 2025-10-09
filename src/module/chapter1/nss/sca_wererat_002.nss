void main()
{
 object oPC=GetPCSpeaker();
 object oDoor=GetNearestObjectByTag("BBDoor18");

 if (GetLocked(oDoor) && GetIsObjectValid(GetItemPossessedBy(oPC,"banditkey001")))
  {
   AssignCommand(oPC,ActionMoveToObject(oDoor));
   AssignCommand(oPC,ActionUnlockObject(oDoor));
  }

 else
  {
   SpeakString("You cannot unlock the door");
  }
}
