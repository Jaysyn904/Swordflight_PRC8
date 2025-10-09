void main()
{
 object oPC=GetPCSpeaker();
 object oArea=GetArea(OBJECT_SELF);
 int nLevel=GetHitDice(oPC);
 int nBonus=480/nLevel; //60, 120
 object oLoc=GetObjectByTag("wp_abysstrack001");
 location lTrackA=GetLocation(GetObjectByTag("wp_abysstrack002"));
 location lTrackB=GetLocation(GetObjectByTag("wp_abysstrack003"));
 location lTrackC=GetLocation(GetObjectByTag("wp_abysstrack004"));
 location lDoor=GetLocation(oLoc);

 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_trackstat001",lTrackA);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_trackstat001",lTrackB);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_trackstat001",lTrackC);
 CreateObject(OBJECT_TYPE_PLACEABLE,"secretdoor004",lDoor);
 SendMessageToPC(oPC,"You have used your tracking skills to find something.");
 GiveXPToCreature(oPC,75+nBonus+d10());
 SetLocalInt(oArea,"TRACKDONE",TRUE);
 SetMapPinEnabled(oLoc,1);
}
