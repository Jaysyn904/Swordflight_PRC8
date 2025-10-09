void main()
{
 effect eWeird=EffectVisualEffect(VFX_FNF_WEIRD);
 location lSelf=GetLocation(OBJECT_SELF);

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eWeird,lSelf);
}
