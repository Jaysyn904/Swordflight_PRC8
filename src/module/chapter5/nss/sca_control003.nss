void main()
{
 object oPC=GetPCSpeaker();
 effect eHitA=EffectDamage(d4(2),DAMAGE_TYPE_ELECTRICAL);
 effect eHitB=EffectDamage(d4(2),DAMAGE_TYPE_SONIC);
 effect eHitC=EffectDamage(d4());
 effect eVis=EffectVisualEffect(VFX_IMP_LIGHTNING_S);
 int nDone=GetLocalInt(OBJECT_SELF,"ZAPDONE");

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitA,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitB,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitC,oPC);
 PlayVoiceChat(VOICE_CHAT_PAIN2,oPC);

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,8+d6());
   SetLocalInt(OBJECT_SELF,"ZAPDONE",TRUE);
  }
}
