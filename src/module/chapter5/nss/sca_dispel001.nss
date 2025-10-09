#include "x0_i0_spells"

void main()
{
 object oPC=GetPCSpeaker();
 effect eVis=EffectVisualEffect(VFX_FNF_DISPEL);

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 RemoveSpecificEffect(EFFECT_TYPE_IMMUNITY,oPC);
}
