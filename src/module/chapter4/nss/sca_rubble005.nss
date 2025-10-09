void main()
{
 object oPC=GetPCSpeaker();
 effect eDamage=EffectDamage(d6(5),DAMAGE_TYPE_BLUDGEONING);
 effect ePush=EffectKnockdown();

 //BlackScreen(oPC);
 ActionPauseConversation();
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oPC);
 DelayCommand(0.1,ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePush,oPC,2.0));
 DelayCommand(2.1,ActionResumeConversation());
 //DelayCommand(0.8,FadeFromBlack(oPC,FADE_SPEED_SLOWEST));
 PlayVoiceChat(VOICE_CHAT_PAIN1,oPC);
}
