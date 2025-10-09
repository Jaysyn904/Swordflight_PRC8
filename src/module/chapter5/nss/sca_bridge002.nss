void main()
{
 object oPC=GetPCSpeaker();
 object oRope=GetItemPossessedBy(oPC,"rope001");
 location lRopeA=GetLocation(GetObjectByTag("wp_brkbridge004"));
 location lRopeB=GetLocation(GetObjectByTag("wp_brkbridge005"));
 object oBridgeB=GetObjectByTag("pl_brkbridge002");

 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_udrope003",lRopeA);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_udrope003",lRopeB);
 DestroyObject(oRope);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 SetLocalInt(oBridgeB,"PCTALK",1);
}
