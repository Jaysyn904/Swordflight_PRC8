void main()
{
 object oPC=GetPCSpeaker();
 object oArea=GetArea(OBJECT_SELF);
 int nLevel=GetHitDice(oPC);
 int nBonus=480/nLevel; //60, 120
 object oLoc=GetObjectByTag("wp_dr_warquest031");
 location lTrackA=GetLocation(GetObjectByTag("wp_orctrack001"));
 location lTrackB=GetLocation(GetObjectByTag("wp_orctrack002"));
 location lTrackC=GetLocation(GetObjectByTag("wp_orctrack003"));
 location lDoor=GetLocation(oLoc);

 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_trackstat001",lTrackA);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_trackstat001",lTrackB);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_trackstat001",lTrackC);
 CreateObject(OBJECT_TYPE_PLACEABLE,"scrtdr_orc002",lDoor);
 CreateObject(OBJECT_TYPE_PLACEABLE,"sparkmark001",lDoor);
 SendMessageToPC(oPC,"You have used your tracking skills to find something.");
 GiveXPToCreature(oPC,75+nBonus+d10());
 SetLocalInt(oArea,"TRACKDONE",TRUE);
 SetMapPinEnabled(oLoc,1);
}
