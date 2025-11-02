#include "prc_inc_racial"

void main()
{
 object oTarget=GetEnteringObject();
 int nRace=MyPRCGetRacialType(oTarget);

 if (GetIsPC(oTarget))
  FloatingTextStringOnCreature("Writhing Tendrils of Negative Energy seem to have materialized here.",oTarget);

 if (nRace==RACIAL_TYPE_UNDEAD || nRace==RACIAL_TYPE_CONSTRUCT || GetTag(oTarget)=="shadow002" || GetTag(oTarget)=="thrax001")
  return;

 int nRndA=d6(2);
 int nRndB=d4(2);

 if (ReflexSave(oTarget,18) < 1)
  {
   nRndA=nRndA*2;
   nRndB=nRndB*2;
  }

 effect eDamA=EffectDamage(nRndA,DAMAGE_TYPE_NEGATIVE);
 effect eDamB=EffectDamage(nRndB,DAMAGE_TYPE_MAGICAL);
 effect eHit=EffectVisualEffect(VFX_IMP_NEGATIVE_ENERGY);
 effect eDrn=SupernaturalEffect(EffectNegativeLevel(1));

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamA,oTarget);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamB,oTarget);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oTarget);

 if (d3()==2 && FortitudeSave(oTarget,17,SAVING_THROW_TYPE_NEGATIVE) < 1)
  ApplyEffectToObject(DURATION_TYPE_PERMANENT,eDrn,oTarget);
}
