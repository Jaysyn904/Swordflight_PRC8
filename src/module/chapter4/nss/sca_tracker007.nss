void main()
{
 object oPC=GetPCSpeaker();
 object oArea=GetArea(OBJECT_SELF);
 int nLevel=GetHitDice(oPC);
 int nBonus=120/nLevel; //60
 location lTrackA=GetLocation(GetObjectByTag("wp_dridtrak001"));
 location lTrackB=GetLocation(GetObjectByTag("wp_dridtrak002"));
 location lTrackC=GetLocation(GetObjectByTag("wp_dridtrak003"));

 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_trackstat001",lTrackA);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_trackstat001",lTrackB);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_uncover002",lTrackC);
 CreateObject(OBJECT_TYPE_PLACEABLE,"sparkmark001",lTrackC);
 SendMessageToPC(oPC,"You have used your tracking skills to find something.");
 GiveXPToCreature(oPC,125+nBonus+d10());
 SetLocalInt(oArea,"TRACKDONE",TRUE);
}
