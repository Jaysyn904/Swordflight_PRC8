void main()
{
 object oPC=GetPCSpeaker();
 effect eHitA=EffectDamage(d4(4),DAMAGE_TYPE_ELECTRICAL);
 effect eHitB=EffectDamage(d4(4),DAMAGE_TYPE_SONIC);
 effect eHitC=EffectDamage(d4());
 object oOrb=GetObjectByTag("pl_tombd004");
 effect eBeam=EffectBeam(VFX_BEAM_LIGHTNING,oOrb,BODY_NODE_CHEST);
 effect eVis=EffectVisualEffect(VFX_IMP_SONIC);
 int nDoneA=GetLocalInt(OBJECT_SELF,"ZAPDONE");
 int nDoneB=GetLocalInt(OBJECT_SELF,"ONCEDONE2");
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS")+1;

 SetLocalInt(OBJECT_SELF,"ATTEMPTS",nTry);

 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBeam,oPC,2.0);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitA,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitB,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitC,oPC);
 PlayVoiceChat(VOICE_CHAT_PAIN2,oPC);

 if (nDoneA==FALSE)
  {
   GiveXPToCreature(oPC,8+d6());
   SetLocalInt(OBJECT_SELF,"ZAPDONE",TRUE);
  }

 if (nDoneB==FALSE)
  SetLocalInt(OBJECT_SELF,"ONCEDONE2",TRUE);
}
