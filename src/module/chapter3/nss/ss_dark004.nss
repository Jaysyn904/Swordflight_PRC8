void main()
{
 object oTarget=GetEnteringObject();
 effect eDark=ExtraordinaryEffect(EffectDarkness());
 effect eVis=ExtraordinaryEffect(EffectVisualEffect(VFX_DUR_CESSATE_NEGATIVE));
 effect eDam=EffectDamage(d4(2),DAMAGE_TYPE_NEGATIVE);
 effect eHit=EffectVisualEffect(VFX_IMP_NEGATIVE_ENERGY);
 effect eDrn=SupernaturalEffect(EffectNegativeLevel(1));

 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eDark,oTarget);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eVis,oTarget);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eDam,oTarget);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oTarget);

 if (FortitudeSave(oTarget,16,SAVING_THROW_TYPE_NEGATIVE) < 1)
  ApplyEffectToObject(DURATION_TYPE_PERMANENT,eDrn,oTarget);

 SpeakString("A wall of darkness charged with negative energy blocks your path.");
}
