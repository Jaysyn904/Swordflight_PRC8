//Heavily Modified version of nw_s0_wallfirec.nss (On Heartbeat)

#include "X0_I0_SPELLS"

void main()
{
 effect eDam=EffectDamage(d6(7),DAMAGE_TYPE_SLASHING);
 effect eVis=EffectVisualEffect(VFX_COM_BLOOD_LRG_RED);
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
