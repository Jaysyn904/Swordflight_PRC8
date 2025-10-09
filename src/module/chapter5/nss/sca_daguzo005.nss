void main()
{
 effect ePort=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_2);
 location lSelf=GetLocation(OBJECT_SELF);

 DelayCommand(3.5,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,ePort,lSelf));
 DestroyObject(OBJECT_SELF,5.0);
}
