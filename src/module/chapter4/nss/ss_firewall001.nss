//Heavily Modified version of nw_s0_wallfirea.nss (On Enter)

#include "x2_inc_spellhook"

void main()
{
 effect eDam=EffectDamage(d6(3),DAMAGE_TYPE_FIRE);
 object oTarget=GetEnteringObject();
 effect eVis=EffectVisualEffect(VFX_IMP_FLAME_M);

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oTarget);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eDam,oTarget);
}
