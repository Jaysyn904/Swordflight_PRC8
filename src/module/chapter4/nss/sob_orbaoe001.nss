void main()
{
 location lSelf=GetLocation(OBJECT_SELF);
 effect eStorm=EffectVisualEffect(VFX_FNF_ICESTORM);
 effect eHitA=EffectVisualEffect(VFX_IMP_LIGHTNING_M);
 effect eHitB=EffectVisualEffect(VFX_IMP_FROST_S);
 effect eHitC=EffectVisualEffect(VFX_IMP_SONIC);
 effect eBldg=EffectDamage(d6(6),DAMAGE_TYPE_BLUDGEONING);
 effect eCold=EffectDamage(d6(18),DAMAGE_TYPE_COLD);
 effect eZapA=EffectDamage(d6(12),DAMAGE_TYPE_ELECTRICAL);
 effect eZapB=EffectDamage(d6(6),DAMAGE_TYPE_SONIC);
 object oTarget=GetFirstObjectInShape(SHAPE_SPHERE,RADIUS_SIZE_HUGE,lSelf,FALSE,OBJECT_TYPE_CREATURE);

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eHitA,lSelf);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eStorm,lSelf);

 while (GetIsObjectValid(oTarget))
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitB,oTarget);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eBldg,oTarget);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eCold,oTarget);

   if (GetIsEnemy(oTarget))
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitA,oTarget);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitC,oTarget);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eZapA,oTarget);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eZapB,oTarget);
    }

   oTarget=GetNextObjectInShape(SHAPE_SPHERE,RADIUS_SIZE_HUGE,lSelf,FALSE,OBJECT_TYPE_CREATURE);
  }
}
