//Heavily Modified version of NW_S0_AcidFogC.nss (On Heartbeat)

#include "X0_I0_SPELLS"

void main()
{
 effect eHitA=EffectDamage(d4(5),DAMAGE_TYPE_PIERCING);
 effect eHitB=EffectDamage(d2(2));
 effect eVis=EffectVisualEffect(VFX_COM_BLOOD_REG_RED);
 effect eSick=EffectDisease(DISEASE_DEMON_FEVER);
 object oTarget=GetFirstInPersistentObject(OBJECT_SELF);

 while(GetIsObjectValid(oTarget))
  {
   if (spellsIsTarget(oTarget,SPELL_TARGET_STANDARDHOSTILE,GetAreaOfEffectCreator()))
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oTarget);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitA,oTarget);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitB,oTarget);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eSick,oTarget);
    }

   oTarget=GetNextInPersistentObject(OBJECT_SELF);
  }
}
