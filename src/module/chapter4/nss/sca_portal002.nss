void main()
{
 object oPC=GetPCSpeaker();
 object oPortA=GetObjectByTag("wp_shortcut004");
 object oPortB=GetObjectByTag("wp_shortcut003");
 location lPortA=GetLocation(oPortA);
 location lPortB=GetLocation(oPortB);

 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_arccircle004",lPortB,TRUE);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_portal016",lPortA,TRUE);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_portal015",lPortB,TRUE);
 SetMapPinEnabled(oPortA,1);
 SetMapPinEnabled(oPortB,1);
 GiveXPToCreature(oPC,50);
 SetLocalInt(OBJECT_SELF,"PCTALK",4);
}
