//Heavily Modified version of nw_s0_wallfirea.nss (On Enter)

//#include "X0_I0_SPELLS"
#include "x2_inc_spellhook"

void main()
{
 effect eDam=EffectDamage(d6(5),DAMAGE_TYPE_SLASHING);
 object oTarget=GetEnteringObject();
 effect eVis=EffectVisualEffect(VFX_COM_BLOOD_LRG_RED);

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oTarget);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eDam,oTarget);
}
