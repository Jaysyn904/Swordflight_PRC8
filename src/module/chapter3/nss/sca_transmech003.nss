void main()
{
 object oPC=GetPCSpeaker();
 object oArea=GetArea(OBJECT_SELF);
 object oDeviceA=GetObjectByTag("pl_transmech005");
 object oDeviceB=GetObjectByTag("pl_transmech006");
 object oPspwnA=GetObjectByTag("wp_ogredrop011");
 object oPspwnB=GetObjectByTag("wp_ogredrop012");
 location lPspwnA=GetLocation(oPspwnA);
 location lPspwnB=GetLocation(oPspwnB);

 object oPortA=CreateObject(OBJECT_TYPE_PLACEABLE,"pl_portogre001",lPspwnA,TRUE);
 object oPortB=CreateObject(OBJECT_TYPE_PLACEABLE,"pl_portogre001",lPspwnB,TRUE);

 SetMapPinEnabled(oPspwnA,1);
 SetMapPinEnabled(oPspwnB,1);
 SetLocalString(oPortA,"MYJUMP","wp_ogredrop012");
 AssignCommand(oDeviceA,ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE));
 AssignCommand(oDeviceB,ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE));
 GiveXPToCreature(oPC,75);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
