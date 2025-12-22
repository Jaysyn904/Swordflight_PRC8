// Heavily Modified version of nw_s0_wallfirec.nss (On Heartbeat)
#include "prc_inc_spells"
#include "prcsp_reputation"

void main()
{
    object oAoE    = OBJECT_SELF;
    object oCreator = GetAreaOfEffectCreator();

    int    nDamage = d6(4);
    effect eDam    = EffectDamage(nDamage, DAMAGE_TYPE_FIRE);
    effect eVis    = EffectVisualEffect(VFX_IMP_FLAME_M);

    object oTarget = GetFirstInPersistentObject(oAoE);

    while (GetIsObjectValid(oTarget))
    {
        if (spellsIsTarget(oTarget, SPELL_TARGET_STANDARDHOSTILE, oCreator))
        {
            ApplyEffectToObject(DURATION_TYPE_INSTANT, eDam, oTarget);
            ApplyEffectToObject(DURATION_TYPE_INSTANT, eVis, oTarget);
        }

        oTarget = GetNextInPersistentObject(oAoE);
    }
}