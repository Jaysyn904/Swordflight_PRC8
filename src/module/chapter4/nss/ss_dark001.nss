void main()
{
 object oTarget=GetEnteringObject();
 int nType=GetObjectType(oTarget);

 if (nType != OBJECT_TYPE_CREATURE)
  return;

 int nAlign=GetAlignmentGoodEvil(oTarget);
 int nGood=GetGoodEvilValue(oTarget);
 //int nLaw=GetLawChaosValue(oTarget)/5;
 int nHitA=nGood; //+(nGood/4); //+nLaw;
 int nHitB=d6(3)+3;
 effect eHitA=EffectDamage(nHitA,DAMAGE_TYPE_DIVINE);
 effect eVis=EffectVisualEffect(VFX_IMP_NEGATIVE_ENERGY);

 if (nAlign==ALIGNMENT_GOOD)
  nHitB=nHitB*2;

 effect eHitB=EffectDamage(nHitB,DAMAGE_TYPE_NEGATIVE);

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitA,oTarget);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oTarget);

 if (nAlign != ALIGNMENT_EVIL)
  ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitB,oTarget);

 if (GetIsPC(oTarget))
  FloatingTextStringOnCreature("Writhing Tendrils of energy fill the floor here.",oTarget);
}
