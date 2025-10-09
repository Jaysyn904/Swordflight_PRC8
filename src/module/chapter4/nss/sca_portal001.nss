void main()
{
 object oPC=GetPCSpeaker();
 object oPortA=GetObjectByTag("wp_shortcut002");
 object oPortB=GetObjectByTag("wp_shortcut001");
 location lPortA=GetLocation(oPortA);
 location lPortB=GetLocation(oPortB);

 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_portal013",lPortA,TRUE);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_portal014",lPortB,TRUE);
 SetMapPinEnabled(oPortA,1);
 SetMapPinEnabled(oPortB,1);
 GiveXPToCreature(oPC,50);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
