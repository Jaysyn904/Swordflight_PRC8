void main()
{
 //object oPC=GetLastUsedBy();
 object oDoorA=GetObjectByTag("dr_drow008");
 object oDoorB=GetObjectByTag("dr_drow009");
 object oDoorC=GetObjectByTag("dr_drow010");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nDone==FALSE)
  {
   ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);

   if (GetIsObjectValid(oDoorA))
    {
     SetLocked(oDoorA,FALSE);
     AssignCommand(oDoorA,ActionOpenDoor(oDoorA));
    }

   if (GetIsObjectValid(oDoorB))
    {
     SetLocked(oDoorB,FALSE);
     AssignCommand(oDoorB,ActionOpenDoor(oDoorB));
    }

   if (GetIsObjectValid(oDoorC))
    {
     SetLocked(oDoorC,FALSE);
     AssignCommand(oDoorC,ActionOpenDoor(oDoorC));
    }


   if (GetIsObjectValid(oDoorA) || GetIsObjectValid(oDoorB) || GetIsObjectValid(oDoorC))
    {
     SpeakString("Operating the lever unlocks and opens the doors before you.");
    }

   else
    {
     SpeakString("Operating the lever unlocks and opens the doors before you - or would if you had not destroyed them.");
    }

   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 else
  {
   SpeakString("The lever appears to have jammed somehow. Nothing happens when you attempt to use it again.");
  }

 //ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
}
