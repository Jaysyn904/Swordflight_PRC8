void main()
{
 object oPC=GetPCSpeaker();
 effect eVis=EffectVisualEffect(VFX_IMP_LIGHTNING_S);
 effect eHitA=EffectDamage(d6(5),DAMAGE_TYPE_ELECTRICAL);
 effect eHitB=EffectDamage(d4());

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitA,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitB,oPC);
 PlayVoiceChat(VOICE_CHAT_PAIN1,oPC);
}
