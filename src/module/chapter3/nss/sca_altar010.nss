//Gives PC rewards for purifying evil.

#include "prc_inc_racial"

void FakeRestore(object oTarget)
{
    effect eVisual = EffectVisualEffect(VFX_IMP_RESTORATION_GREATER);

    effect eBad = GetFirstEffect(oTarget);
    //Search for negative effects
    while(GetIsEffectValid(eBad))
    {
        if (GetEffectType(eBad) == EFFECT_TYPE_ABILITY_DECREASE ||
            GetEffectType(eBad) == EFFECT_TYPE_AC_DECREASE ||
            GetEffectType(eBad) == EFFECT_TYPE_ATTACK_DECREASE ||
            GetEffectType(eBad) == EFFECT_TYPE_DAMAGE_DECREASE ||
            GetEffectType(eBad) == EFFECT_TYPE_DAMAGE_IMMUNITY_DECREASE ||
            GetEffectType(eBad) == EFFECT_TYPE_SAVING_THROW_DECREASE ||
            GetEffectType(eBad) == EFFECT_TYPE_SPELL_RESISTANCE_DECREASE ||
            GetEffectType(eBad) == EFFECT_TYPE_SKILL_DECREASE ||
            GetEffectType(eBad) == EFFECT_TYPE_BLINDNESS ||
            GetEffectType(eBad) == EFFECT_TYPE_DEAF ||
            GetEffectType(eBad) == EFFECT_TYPE_CURSE ||
            GetEffectType(eBad) == EFFECT_TYPE_DISEASE ||
            GetEffectType(eBad) == EFFECT_TYPE_POISON ||
            GetEffectType(eBad) == EFFECT_TYPE_PARALYZE ||
            GetEffectType(eBad) == EFFECT_TYPE_NEGATIVELEVEL)
        {
            //Remove effect if it is negative.
            RemoveEffect(oTarget, eBad);
        }
        eBad = GetNextEffect(oTarget);
    }
    /*if(MyPRCGetRacialType(oTarget) != RACIAL_TYPE_UNDEAD)
    {
        //Apply the VFX impact and effects
        int nHeal = GetMaxHitPoints(oTarget) - GetCurrentHitPoints(oTarget);
        effect eHeal = EffectHeal(nHeal);
//        if (nHeal > 0)
//            ApplyEffectToObject(DURATION_TYPE_INSTANT, eHeal, oTarget);
        // Mar 2, 2004: Always heal at least one hp. Otherwise, if you have the wounding effect
        // but are at max hp (because of regeneration or whatever), the wounding will not
        // be removed.
        if(nHeal<1) nHeal=1;
        ApplyEffectToObject(DURATION_TYPE_INSTANT, eHeal, oTarget);
    }*/
    ApplyEffectToObject(DURATION_TYPE_INSTANT, eVisual, oTarget);
}

void main()
{
 object oPC = GetPCSpeaker();
 //effect eAttack=EffectAttackIncrease(1);
 //effect eArmor=EffectACIncrease(1);
 //effect eSave=EffectSavingThrowIncrease(SAVING_THROW_ALL,1);
 //effect eHeal=EffectHeal(GetMaxHitPoints(oPC));
 effect ePurify=EffectVisualEffect(VFX_FNF_STRIKE_HOLY);
 effect eVis=EffectVisualEffect(VFX_IMP_HEALING_X);

 //ActionPauseConversation();

 //AdjustAlignment(oPC,ALIGNMENT_GOOD,1);
 //RemoveEffects(oPC);

 //ApplyEffectToObject(DURATION_TYPE_INSTANT,eHeal,oPC);
 //ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eAttack,oPC,2160.0);
 //ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eArmor,oPC,2160.0);
 //ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSave,oPC,2160.0);
 FakeRestore(oPC);
 GiveXPToCreature(oPC,150);
 DelayCommand(1.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,ePurify,OBJECT_SELF));
 DelayCommand(1.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC));
 //SetLocalInt(OBJECT_SELF,"PCTALK",1);

 //ActionResumeConversation();
}
