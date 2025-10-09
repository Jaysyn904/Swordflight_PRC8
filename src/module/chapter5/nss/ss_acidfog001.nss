//Heavily Modified version of NW_S0_AcidFogA.nss (On Enter)

void main()
{
 int nHit=d4(5); //d4(4)

 if (d3()==3)
  nHit=nHit+d10(); //+d6

 effect eDam=EffectDamage(nHit,DAMAGE_TYPE_ACID);
 effect eVis=EffectVisualEffect(VFX_IMP_ACID_S);
 effect ePsn=EffectPoison(POISON_DEATHBLADE);
 object oTarget = GetEnteringObject();

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oTarget);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eDam,oTarget);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,ePsn,oTarget);
}
