void main()
{
 location lSummon=GetLocation(OBJECT_SELF);
 effect eSummon=EffectSummonCreature("elemooze004", VFX_FNF_SUMMON_MONSTER_2,1.0,1);
 ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eSummon,lSummon,8640.0);
}
