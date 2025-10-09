void main()
{
 effect eDispel=EffectVisualEffect(VFX_FNF_DISPEL);

 DelayCommand(1.0,ApplyEffectToObject(DURATION_TYPE_INSTANT,eDispel,OBJECT_SELF));
 DestroyObject(OBJECT_SELF,6.0);
}
