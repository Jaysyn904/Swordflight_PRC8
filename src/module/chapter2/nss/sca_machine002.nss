void main()
{
 object oPC=GetPCSpeaker();
 effect eDamage=EffectDamage(d4(),DAMAGE_TYPE_ELECTRICAL);
 effect eHit=EffectVisualEffect(VFX_COM_HIT_ELECTRICAL);

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
 PlayVoiceChat(VOICE_CHAT_PAIN1,oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
}
