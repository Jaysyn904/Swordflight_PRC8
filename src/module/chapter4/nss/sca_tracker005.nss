void main()
{
 object oPC=GetPCSpeaker();
 object oArea=GetArea(OBJECT_SELF);
 int nLevel=GetHitDice(oPC);
 int nBonus=120/nLevel; //60
 object oPool=GetObjectByTag("pl_explpool001");
 object oLoc=GetObjectByTag("wp_expltrack004");
 location lTrackA=GetLocation(GetObjectByTag("wp_expltrack001"));
 location lTrackB=GetLocation(GetObjectByTag("wp_expltrack002"));
 location lTrackC=GetLocation(GetObjectByTag("wp_expltrack003"));
 location lDoor=GetLocation(oLoc);

 SetUseableFlag(oPool,TRUE);
 CreateObject(OBJECT_TYPE_PLACEABLE,"sparkmark001",GetLocation(oPool));
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_trackstat001",lTrackA);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_trackstat001",lTrackB);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_trackstat001",lTrackC);
 SendMessageToPC(oPC,"You have used your tracking skills to find something.");
 GiveXPToCreature(oPC,125+nBonus+d10());
 SetLocalInt(oArea,"TRACKDONE",TRUE);
 SetMapPinEnabled(oLoc,1);
}
