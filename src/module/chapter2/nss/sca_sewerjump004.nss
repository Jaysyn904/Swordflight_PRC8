#include "s_library001"

void main()
{
 object oPC=GetPCSpeaker();
 int nRnd=Random(1)+1;
 effect eChahit=ExtraordinaryEffect(EffectAbilityDecrease(ABILITY_CHARISMA,d3()));

 BlackScreen(oPC);
 PlaySound("as_na_splash1");
 DelayCommand(0.5,PlayVoiceChat(VOICE_CHAT_CUSS,oPC));
 DelayCommand(0.75,FadeFromBlack(oPC,FADE_SPEED_SLOW));

 if (nRnd==1)
  {
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eChahit,oPC,8640.0);
  }

 ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDisease(DISEASE_FILTH_FEVER),oPC);
}
