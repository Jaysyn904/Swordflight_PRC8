void main()
{
 object oPC=GetPCSpeaker();
 effect eDamage=EffectDamage(d6(),DAMAGE_TYPE_MAGICAL);
 effect eHit=EffectVisualEffect(VFX_IMP_MAGBLUE);

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
 PlayVoiceChat(VOICE_CHAT_PAIN1,oPC);
}
