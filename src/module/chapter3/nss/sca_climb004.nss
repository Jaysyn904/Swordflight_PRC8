#include "s_library001"

void main()
{
 object oPC=GetPCSpeaker();
 effect eDamage=EffectDamage(d6(5),DAMAGE_TYPE_BLUDGEONING);
 effect ePush=EffectKnockdown();
 location lJump=GetLocation(GetObjectByTag("wp_catdrop002"));

 FullJump(oPC,lJump);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oPC);
 DelayCommand(0.8,ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePush,oPC,4.0));
 PlayVoiceChat(VOICE_CHAT_PAIN1,oPC);
 DelayCommand(2.0,FloatingTextStringOnCreature("You reach the bottom of the shaft, though not quite the way you intended.",oPC));
}

