//Heavily Modified version of NW_S0_AcidFogA.nss (On Enter)

void main()
{
 int nHit=d4(5); //d4(4)
 int nRnd=d3();
 object oTarget = GetEnteringObject();

 if (nRnd==3)
  {
   nHit=nHit+d10(); //+d6
   FloatingTextStringOnCreature("This fiery cloud burns any who enter it.",oTarget);
  }

 effect eDam=EffectDamage(nHit,DAMAGE_TYPE_FIRE);
 effect eVis=EffectVisualEffect(VFX_IMP_FLAME_S);
 //effect eSlw=EffectSlow();


 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oTarget);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eDam,oTarget);
 //ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSlw,oTarget,6.0);
}
