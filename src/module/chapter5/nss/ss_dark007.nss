void main()
{
 object oTarget=GetEnteringObject();
 effect eDark=ExtraordinaryEffect(EffectDarkness());
 effect eVis=ExtraordinaryEffect(EffectVisualEffect(VFX_DUR_CESSATE_NEGATIVE));

 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eDark,oTarget);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eVis,oTarget);
}
