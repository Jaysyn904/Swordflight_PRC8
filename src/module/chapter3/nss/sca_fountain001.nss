void main()
{
 object oPC=GetPCSpeaker();
 int nEvil=100-GetAlignmentGoodEvil(oPC);
 int nWater=d10(2)+nEvil;

 PlayVoiceChat(VOICE_CHAT_PAIN2,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(nWater,DAMAGE_TYPE_POSITIVE),oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectPoison(POISON_WYVERN_POISON),oPC);
 GiveXPToCreature(oPC,nWater/2);
 SendMessageToPC(oPC,"The water burns! Perhaps its powers are not compatible with one of your alignment.");
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
