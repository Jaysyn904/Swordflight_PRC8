void main()
{
 object oPC=GetPCSpeaker();
 effect eDamage=EffectDamage(d6(3)+6,DAMAGE_TYPE_MAGICAL);
 effect eVis=EffectVisualEffect(VFX_IMP_MIRV);
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 PlayVoiceChat(VOICE_CHAT_PAIN2,oPC);

 if (nTalk < 1)
  SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
