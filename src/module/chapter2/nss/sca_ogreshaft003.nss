void main()
{
 object oPC=GetPCSpeaker();
 object oBoulder=GetObjectByTag("pl_ogreboulder001");
 object oRopept=GetObjectByTag("wp_mmrope001");
 location lRope=GetLocation(oRopept);

 GiveXPToCreature(oPC,15);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_mmrope001",lRope);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 SetLocalInt(oBoulder,"PCTALK",1);
}
