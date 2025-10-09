//:: Based on: X0_TRAPFTL_NEBUR
//:: OnTriggered script for a projectile trap
//:: Spell fired: SPELL_NEGATIVE_ENERGY_BURST
//:: Spell caster level: 16

#include "x0_i0_projtrap"

void main()
{
 string sTag=GetStringRight(GetTag(OBJECT_SELF),3);
 object oSource=GetObjectByTag("necorb"+sTag);

 TriggerProjectileTrap(SPELL_NEGATIVE_ENERGY_BURST, GetEnteringObject(), 16, oSource);
}

