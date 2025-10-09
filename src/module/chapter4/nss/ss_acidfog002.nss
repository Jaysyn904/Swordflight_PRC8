//Heavily Modified version of NW_S0_AcidFogC.nss (On Heartbeat)

#include "X0_I0_SPELLS"

void main()
{
 int nHit=d4(5); //d4(4)

 if (d3()==3)
  nHit=nHit+d10(); //+d6

 effect eDam=EffectDamage(nHit,DAMAGE_TYPE_ACID);
 effect eVis=EffectVisualEffect(VFX_IMP_ACID_S);
 effect ePsn=EffectPoison(POISON_DEATHBLADE);
 object oTarget=GetFirstInPersistentObject(OBJECT_SELF);

 while(GetIsObjectValid(oTarget))
  {
   if (spellsIsTarget(oTarget,SPELL_TARGET_STANDARDHOSTILE,GetAreaOfEffectCreator()))
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDam,oTarget);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oTarget);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,ePsn,oTarget);
    }

   oTarget=GetNextInPersistentObject(OBJECT_SELF);
  }
}
