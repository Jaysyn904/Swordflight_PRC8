void main()
{
 object oPC=GetPCSpeaker();
 effect eVis=EffectVisualEffect(VFX_IMP_REDUCE_ABILITY_SCORE);
 effect eDur=EffectVisualEffect(VFX_DUR_CESSATE_NEGATIVE);
 effect eDrain=EffectNegativeLevel(1);
 effect eLink=EffectLinkEffects(eDrain,eDur);
 effect eHitA=EffectDamage(d6(3)+6,DAMAGE_TYPE_NEGATIVE);
 effect eHitB=EffectDamage(d6(3)+6,DAMAGE_TYPE_MAGICAL);
 int nMod=GetAbilityModifier(ABILITY_CONSTITUTION,oPC);
 int nXP=12+d6()+(nMod*3);

//AssignCommand(oPC,ActionPlayAnimation(ANIMATION_FIREFORGET_DRINK));
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitA,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitB,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eLink,oPC,2160.0);
 AssignCommand(oPC,PlayVoiceChat(VOICE_CHAT_POISONED));
 GiveXPToCreature(oPC,nXP);
}
