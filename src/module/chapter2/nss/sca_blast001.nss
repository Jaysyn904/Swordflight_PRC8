void main()
{
 object oPC=GetPCSpeaker();
 effect eDamage=EffectDamage(d6(),DAMAGE_TYPE_MAGICAL);

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oPC);
 PlayVoiceChat(VOICE_CHAT_PAIN3,oPC);
}
