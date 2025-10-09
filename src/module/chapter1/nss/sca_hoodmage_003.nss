void main()
{
 effect eSpawn=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);
 location lHood=GetLocation(GetObjectByTag("hoodmage001"));

  ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eSpawn,lHood);
  DestroyObject(OBJECT_SELF);
}
