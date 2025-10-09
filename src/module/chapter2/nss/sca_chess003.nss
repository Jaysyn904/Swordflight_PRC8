void main()
{
 object oPC=GetPCSpeaker();
 object oPawn=GetObjectByTag("pl_chesspiece002");
 location lMove=GetLocation(GetObjectByTag("wp_statuemove002"));
 location lStart=GetLocation(oPawn);
 effect ePort=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,ePort,lStart);
 SetPlotFlag(oPawn,FALSE);
 DestroyObject(oPawn);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_statue002",lMove);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,ePort,lMove);
 GiveXPToCreature(oPC,50);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
