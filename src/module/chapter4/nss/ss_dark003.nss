void main()
{
 object oTarget=GetEnteringObject();
 int nType=GetObjectType(oTarget);

 if (nType != OBJECT_TYPE_CREATURE)
  return;

 int nGood=GetGoodEvilValue(oTarget);
 int nLaw=GetLawChaosValue(oTarget);
 int nChaos=(100-nLaw)/5;
 int nHit=nGood+nChaos;
 effect eHit=EffectDamage(nHit,DAMAGE_TYPE_MAGICAL);
 effect eVis=EffectVisualEffect(VFX_IMP_NEGATIVE_ENERGY);

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oTarget);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oTarget);

 if (GetIsPC(oTarget))
  FloatingTextStringOnCreature("Writhing Tendrils of energy fill the floor here.",oTarget);
}
