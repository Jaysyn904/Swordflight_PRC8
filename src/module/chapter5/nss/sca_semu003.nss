void main()
{
 object oPlace=GetObjectByTag("wp_dragons001");
 location lPlace=GetLocation(oPlace);

 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_portal006",lPlace,TRUE);
 SetMapPinEnabled(oPlace,1);
 SetLocalInt(GetModule(),"DRAGONQUEST",2);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
