//Heavily Modified version of NW_S0_AcidFogC.nss (On Heartbeat)

#include "X0_I0_SPELLS"

void main()
{
 int nHit=d4(3);
 effect eVis=EffectVisualEffect(VFX_IMP_ACID_S);
 effect eDis=EffectDisease(DISEASE_SOLDIER_SHAKES);
 effect ePsn=EffectPoison(POISON_COLOSSAL_SPIDER_VENOM);
 object oTarget = GetEnteringObject();
 int nFort=FortitudeSave(oTarget,30);

 if (nFort > 0)
  nHit=nHit/2;

 effect eHit=EffectDamage(nHit,DAMAGE_TYPE_ACID);

 while(GetIsObjectValid(oTarget))
  {
   if (spellsIsTarget(oTarget,SPELL_TARGET_STANDARDHOSTILE,GetAreaOfEffectCreator()))
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oTarget);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oTarget);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,ePsn,oTarget);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDis,oTarget);
    }

   oTarget=GetNextInPersistentObject(OBJECT_SELF);
  }
}
