void main()
{
 object oPC=GetPCSpeaker();
 effect eDamage=EffectDamage(d4(),DAMAGE_TYPE_ACID);
 effect eHit=EffectVisualEffect(VFX_IMP_ACID_S);

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
 PlayVoiceChat(VOICE_CHAT_PAIN1,oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
