//Heavily Modified version of NW_S0_AcidFogA.nss (On Enter)

void main()
{
 effect eHitA=EffectDamage(d4(3),DAMAGE_TYPE_NEGATIVE);
 effect eHitB=EffectDamage(d4(3),DAMAGE_TYPE_ACID);
 effect eVis=EffectVisualEffect(VFX_IMP_NEGATIVE_ENERGY);
 effect eDis=EffectDisease(DISEASE_GHOUL_ROT);
 object oTarget = GetEnteringObject();

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oTarget);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitA,oTarget);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitB,oTarget);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eDis,oTarget);
}
