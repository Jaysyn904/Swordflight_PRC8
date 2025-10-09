void main()
{
 object oPC=GetPCSpeaker();
 location lPC=GetLocation(oPC);
 object oArea=GetArea(OBJECT_SELF);

 CreateObject(OBJECT_TYPE_PLACEABLE,"x2_plc_hole_b",lPC);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_treaschest001",lPC);
 GiveXPToCreature(oPC,25+d8());
 SendMessageToPC(oPC,"You have found some buried treasure.");
 SetLocalInt(oArea,"TRACKDONE",TRUE);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
