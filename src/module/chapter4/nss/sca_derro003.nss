void main()
{
 location lSelf=GetLocation(OBJECT_SELF);
 effect eSummon=EffectSummonCreature("penguin001",VFX_FNF_SUMMON_MONSTER_1,0.0,1);

 PlayAnimation(ANIMATION_LOOPING_CONJURE1,1.0,3.0);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSummon,OBJECT_SELF,4320.0);
}
