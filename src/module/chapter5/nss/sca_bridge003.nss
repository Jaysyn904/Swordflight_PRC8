void main()
{
 object oPC=GetPCSpeaker();
 effect eDamage=EffectDamage(d6(20)+10,DAMAGE_TYPE_BLUDGEONING);
 effect ePush=EffectKnockdown();
 string sDest=GetLocalString(OBJECT_SELF,"MYJUMP");
 location lDest=GetLocation(GetObjectByTag("wp_brkbridge003"));

 BlackScreen(oPC);
 AssignCommand(oPC,JumpToLocation(lDest));
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oPC);
 DelayCommand(0.1,ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePush,oPC,1.9));
 DelayCommand(1.0,FadeFromBlack(oPC,FADE_SPEED_SLOWEST));
 PlayVoiceChat(VOICE_CHAT_PAIN1,oPC);
}
