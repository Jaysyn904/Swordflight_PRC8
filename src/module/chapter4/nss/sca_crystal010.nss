void main()
{
 object oPC=GetPCSpeaker();
 object oZar=GetObjectByTag("zarala001");
 effect eVis=EffectVisualEffect(VFX_IMP_LIGHTNING_M);
 effect eHitA=EffectDamage(d4(4),DAMAGE_TYPE_ACID);
 effect eHitB=EffectDamage(d4(4),DAMAGE_TYPE_COLD);
 effect eHitC=EffectDamage(d4(4),DAMAGE_TYPE_ELECTRICAL);
 effect eHitD=EffectDamage(d4(4),DAMAGE_TYPE_FIRE);

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitA,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitB,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitC,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitD,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oZar);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitA,oZar);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitB,oZar);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitC,oZar);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitD,oZar);
 PlayVoiceChat(VOICE_CHAT_PAIN2,oPC);
 PlayVoiceChat(VOICE_CHAT_PAIN1,oZar);
}
