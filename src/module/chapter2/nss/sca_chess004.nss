void main()
{
 object oPC=GetPCSpeaker();
 object oPawn=GetObjectByTag("pl_chesspiece001");
 location lMove=GetLocation(GetObjectByTag("wp_statuemove003"));
 location lSpwn=GetLocation(GetObjectByTag("wp_keyspwn001"));
 effect ePort=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,ePort,lSpwn);
 SetPlotFlag(oPawn,FALSE);
 DestroyObject(oPawn);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_statue001",lMove);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,ePort,lMove);
 CreateObject(OBJECT_TYPE_ITEM,"chesskey001",lSpwn);
 GiveXPToCreature(oPC,75);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
