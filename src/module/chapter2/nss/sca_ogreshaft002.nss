void main()
{
 object oPC=GetPCSpeaker();
 object oFall=GetObjectByTag("wp_mmrope001");
 location lFall=GetLocation(oFall);
 effect eDamage=EffectDamage(d6(4),DAMAGE_TYPE_BLUDGEONING);
 effect ePush=EffectKnockdown();

 BlackScreen(oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oPC);
 DelayCommand(0.5,ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePush,oPC,4.0));
 DelayCommand(0.8,FadeFromBlack(oPC,FADE_SPEED_SLOWEST));
 PlayVoiceChat(VOICE_CHAT_PAIN1,oPC);
}
