//Heavily Modified version of NW_S0_AcidFogC.nss (On Heartbeat)

#include "x0_i0_match"
#include "nw_i0_spells"
#include "prc_inc_spells"

void main()
{
 effect eHitA=EffectDamage(d4(4),DAMAGE_TYPE_SLASHING);
 effect eHitB=EffectDamage(d6(2),DAMAGE_TYPE_ACID);
 effect eVis=EffectVisualEffect(VFX_IMP_ACID_S);
 effect ePoison=EffectPoison(POISON_PURPLE_WORM_POISON);
 effect eVine=EffectVisualEffect(VFX_DUR_ENTANGLE);
 effect eHold=EffectEntangle();
 effect eTangle=EffectLinkEffects(eHold,eVine);
 int nDC=24+d6(3);
 object oTarget=GetFirstInPersistentObject(OBJECT_SELF);

 while(GetIsObjectValid(oTarget))
  {
   if (spellsIsTarget(oTarget,SPELL_TARGET_STANDARDHOSTILE,GetAreaOfEffectCreator()))
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oTarget);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitA,oTarget);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitB,oTarget);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,ePoison,oTarget);

     if (!PRCMySavingThrow(SAVING_THROW_REFLEX,oTarget,nDC))
       ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eTangle,oTarget,18.0);
    }

   oTarget=GetNextInPersistentObject(OBJECT_SELF);
  }
}
