void main()
{
 object oPC=GetPCSpeaker();
 effect eVis=EffectVisualEffect(VFX_COM_BLOOD_LRG_GREEN);
 effect eDrop=EffectKnockdown();
 effect eHit=EffectDamage(d10(2)+5,DAMAGE_TYPE_POSITIVE);
 int nMod=GetAbilityModifier(ABILITY_CONSTITUTION,oPC);
 int nXP=12+d6()+(nMod*3);

//AssignCommand(oPC,ActionPlayAnimation(ANIMATION_FIREFORGET_DRINK));
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eDrop,oPC,3.3);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDisease(DISEASE_FILTH_FEVER),oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectPoison(POISON_SASSONE_LEAF_RESIDUE),oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 AssignCommand(oPC,PlayVoiceChat(VOICE_CHAT_POISONED));
 GiveXPToCreature(oPC,nXP);
}
