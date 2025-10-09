//Hits nearby objects with lightning bolts
//loosely based on "hx_denfire_hb" from the HOTU campaign

void main()
{
 // Only active if PC is in area.
 if(GetArea(GetFirstPC()) != GetArea(OBJECT_SELF))
  return;

 object oTarget=GetFirstObjectInShape(SHAPE_SPHERE, 10.0, GetLocation(OBJECT_SELF));
 int nStrike=GetLocalInt(OBJECT_SELF,"STRIKEROLL");
 effect eVis=EffectVisualEffect(VFX_IMP_LIGHTNING_M);
 effect eStrike=EffectDamage(d6(nStrike),DAMAGE_TYPE_ELECTRICAL);
 effect eZap=EffectLinkEffects(eVis,eStrike);

 while(GetIsObjectValid(oTarget))
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eZap,oTarget);

   oTarget=GetNextObjectInShape(SHAPE_SPHERE, 10.0, GetLocation(OBJECT_SELF));
  }
}
