void main()
{
 object oPC=GetPCSpeaker();
 object oArea=GetArea(OBJECT_SELF);
 int nLevel=GetHitDice(oPC);
 int nBonus=480/nLevel;
 object oLoc=GetNearestObjectByTag("wp_burychest001");
 location lChest=GetLocation(oLoc);

 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_treaschest002",lChest);
 SendMessageToPC(oPC,"You found some buried treasure.");
 GiveXPToCreature(oPC,90+nBonus+d10());
 SetLocalInt(oArea,"TRACKDONE",TRUE);
 SetMapPinEnabled(oLoc,1);
}
