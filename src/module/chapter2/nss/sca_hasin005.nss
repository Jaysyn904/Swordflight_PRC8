void main()
{
 effect eSummon=EffectSummonCreature("nw_chicken",VFX_FNF_SUMMON_MONSTER_1,0.0,1);

 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSummon,OBJECT_SELF,1000.0);
}
