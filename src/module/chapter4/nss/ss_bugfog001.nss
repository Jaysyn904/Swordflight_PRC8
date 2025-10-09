//Heavily Modified version of NW_S0_AcidFogA.nss (On Enter)

void main()
{
 object oTarget = GetEnteringObject();
 effect eHitA=EffectDamage(d4(3),DAMAGE_TYPE_PIERCING);
 effect eHitB=EffectDamage(d2(2));
 effect eVis=EffectVisualEffect(VFX_COM_BLOOD_REG_RED);
 effect eSick=EffectDisease(DISEASE_DEMON_FEVER);

 FloatingTextStringOnCreature("A swarm of stinging insects surrounds this location, attacking all who approach.",oTarget);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oTarget);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitA,oTarget);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitB,oTarget);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eSick,oTarget);
}
