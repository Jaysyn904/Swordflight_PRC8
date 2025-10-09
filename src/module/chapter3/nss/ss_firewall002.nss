//Heavily Modified version of nw_s0_wallfirec.nss (On Heartbeat)
#include "x2_inc_spellhook"

void main()
{
 effect eDam=EffectDamage(d6(4),DAMAGE_TYPE_FIRE);
 effect eVis=EffectVisualEffect(VFX_IMP_FLAME_M);
 object oTarget=GetFirstInPersistentObject(OBJECT_SELF);

 while(GetIsObjectValid(oTarget))
  {
   if (spellsIsTarget(oTarget,SPELL_TARGET_STANDARDHOSTILE,GetAreaOfEffectCreator()))
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDam,oTarget);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oTarget);
    }

   oTarget=GetNextInPersistentObject(OBJECT_SELF);
  }
}
