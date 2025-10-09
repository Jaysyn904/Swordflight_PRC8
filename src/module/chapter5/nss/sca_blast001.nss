void main()
{
 object oPC=GetPCSpeaker();
 effect eDamage=EffectDamage(d6(3)+6,DAMAGE_TYPE_MAGICAL);
 effect eVis=EffectVisualEffect(VFX_IMP_MIRV);

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 PlayVoiceChat(VOICE_CHAT_PAIN1,oPC);
 SetLocalInt(OBJECT_SELF,"FAILDONE",TRUE);
}
