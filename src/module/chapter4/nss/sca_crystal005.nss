void main()
{
 object oPC=GetPCSpeaker();
 location lSpwn=GetLocation(GetObjectByTag("wp_arcquest003"));
 effect eVis=EffectVisualEffect(VFX_COM_CHUNK_STONE_MEDIUM);
 effect eSong=EffectVisualEffect(VFX_DUR_BARD_SONG);

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwn);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_treaschest005",lSpwn,TRUE);
 ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eSong,lSpwn,3.0);
 GiveXPToCreature(oPC,25);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
