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

 //ActionPauseConversation();

 //AdjustAlignment(oPC,ALIGNMENT_GOOD,1);
 RemoveEffects(oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHeal,oPC);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eAttack,oPC,2160.0);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eArmor,oPC,2160.0);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSave,oPC,2160.0);
 GiveXPToCreature(oPC,50);
 DelayCommand(1.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,ePurify,OBJECT_SELF));
 //SetLocalInt(OBJECT_SELF,"PCTALK",1);

 //ActionResumeConversation();
}
