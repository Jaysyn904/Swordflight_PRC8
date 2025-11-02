void main()
{
 object oPC=GetPCSpeaker();
 object oArea=GetArea(OBJECT_SELF);
 int nLevel=GetHitDice(oPC);
 int nBonus=120/nLevel; //60
 object oLoc=GetObjectByTag("wp_dr_scrtabyss004");
 location lTrackA=GetLocation(GetObjectByTag("wp_abysstrack007"));
 location lTrackB=GetLocation(GetObjectByTag("wp_abysstrack008"));
 location lDoor=GetLocation(oLoc);

 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_trackstat001",lTrackA);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_trackstat001",lTrackB);
 CreateObject(OBJECT_TYPE_PLACEABLE,"dr_scrtabyss004",lDoor);
 SendMessageToPC(oPC,"You have used your tracking skills to find something.");
 GiveXPToCreature(oPC,75+nBonus+d10());
 SetLocalInt(oArea,"TRACKDONE",TRUE);
 SetMapPinEnabled(oLoc,1);
}
