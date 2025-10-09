//Heavily Modified version of NW_S0_AcidFogC.nss (On Heartbeat)

#include "X0_I0_SPELLS"

void main()
{
 effect eHitA=EffectDamage(d4(3),DAMAGE_TYPE_NEGATIVE);
 effect eHitB=EffectDamage(d4(3),DAMAGE_TYPE_ACID);
 effect eVis=EffectVisualEffect(VFX_IMP_NEGATIVE_ENERGY);
 effect eDis=EffectDisease(DISEASE_GHOUL_ROT);
 object oTarget=GetFirstInPersistentObject(OBJECT_SELF);

 while(GetIsObjectValid(oTarget))
  {
   if (spellsIsTarget(oTarget,SPELL_TARGET_STANDARDHOSTILE,GetAreaOfEffectCreator()))
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oTarget);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitA,oTarget);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitB,oTarget);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDis,oTarget);
    }

   oTarget=GetNextInPersistentObject(OBJECT_SELF);
  }
}
