//Gives PC rewards for purifying evil.

#include "nw_i0_plot"

void main()
{
 object oPC = GetPCSpeaker();
 effect eAttack=EffectAttackIncrease(1);
 effect eArmor=EffectACIncrease(1);
 effect eSave=EffectSavingThrowIncrease(SAVING_THROW_ALL,1);
 effect eHeal=EffectHeal(GetMaxHitPoints(oPC));
 effect ePurify=EffectVisualEffect(VFX_FNF_STRIKE_HOLY);
 effect eVis=EffectVisualEffect(VFX_IMP_HEALING_X);

 //ActionPauseConversation();

 //AdjustAlignment(oPC,ALIGNMENT_GOOD,1);
 RemoveEffects(oPC);

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHeal,oPC);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eAttack,oPC,2160.0);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eArmor,oPC,2160.0);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSave,oPC,2160.0);
 GiveXPToCreature(oPC,150);
 DelayCommand(1.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,ePurify,OBJECT_SELF));
 DelayCommand(1.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC));
 //SetLocalInt(OBJECT_SELF,"PCTALK",1);

 //ActionResumeConversation();
}
