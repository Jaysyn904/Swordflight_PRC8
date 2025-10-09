#include "s_library001"

void main()
{
 object oPC=GetPCSpeaker();
 effect eDamage=EffectDamage(d6(5),DAMAGE_TYPE_BLUDGEONING);
 effect ePush=EffectKnockdown();
 string sDest=GetLocalString(OBJECT_SELF,"MYJUMP");
 location lDest=GetLocation(GetObjectByTag(sDest));

 FullJump(oPC,lDest);
 //BlackScreen(oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oPC);
 DelayCommand(0.1,ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePush,oPC,1.0));
 //DelayCommand(0.8,FadeFromBlack(oPC,FADE_SPEED_SLOWEST));
 PlayVoiceChat(VOICE_CHAT_PAIN1,oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
