//On Heartbeat script for Negative Darkness

#include "X0_I0_SPELLS"

void main()
{
 effect eDam=EffectDamage(d4(3),DAMAGE_TYPE_NEGATIVE);
 effect eVis=EffectVisualEffect(VFX_IMP_NEGATIVE_ENERGY);
 effect eDrn=SupernaturalEffect(EffectNegativeLevel(1));
 object oTarget=GetFirstInPersistentObject(OBJECT_SELF);

 while(GetIsObjectValid(oTarget))
  {
   if (spellsIsTarget(oTarget,SPELL_TARGET_STANDARDHOSTILE,GetAreaOfEffectCreator()))
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDam,oTarget);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oTarget);

     if (FortitudeSave(oTarget,20,SAVING_THROW_TYPE_NEGATIVE) < 1)
      ApplyEffectToObject(DURATION_TYPE_PERMANENT,eDrn,oTarget);
    }

   oTarget=GetNextInPersistentObject(OBJECT_SELF);
  }
}
