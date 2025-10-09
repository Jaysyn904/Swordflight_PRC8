void main()
{
 object oPC=GetLastUsedBy();
 int nRnd=Random(2)+2;
 effect eHitA=EffectDamage(d6(12)+12,DAMAGE_TYPE_DIVINE);
 effect eHitB=EffectDamage(d6(12)+12,DAMAGE_TYPE_NEGATIVE);
 effect eHitC=SupernaturalEffect(EffectNegativeLevel(nRnd));
 effect eVis=EffectVisualEffect(VFX_IMP_HARM);

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitA,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitB,oPC);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eHitC,oPC);
 PlayVoiceChat(VOICE_CHAT_PAIN3,oPC);
 SpeakString("This lever blasts you with deadly magic when you operate it.");
}
