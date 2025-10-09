void main()
{
 object oPC=GetPCSpeaker();
 effect eDamage=EffectDamage(d6(2),DAMAGE_TYPE_ACID);

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oPC);
 PlayVoiceChat(VOICE_CHAT_PAIN2,oPC);
}
