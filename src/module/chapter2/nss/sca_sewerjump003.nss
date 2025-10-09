#include "s_library001"

void main()
{
 object oPC=GetPCSpeaker();
 object oJump=GetObjectByTag("wp_sewerjump201");
 effect eChahit=ExtraordinaryEffect(EffectAbilityDecrease(ABILITY_CHARISMA,d3()));

 PlaySound("as_na_splash1");
 FullJump(oPC,GetLocation(oJump));
 DelayCommand(0.5,FloatingTextStringOnCreature("After an unpleasant swim, you have reach the other side.",oPC));
 DelayCommand(0.5,PlayVoiceChat(VOICE_CHAT_CUSS,oPC));
 GiveXPToCreature(oPC,25);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eChahit,oPC,8640.0);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDisease(DISEASE_FILTH_FEVER),oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
