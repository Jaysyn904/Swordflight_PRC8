void main()
{
 object oPC=GetPCSpeaker();
 object oZar=GetObjectByTag("zarala001");
 object oAzg=GetObjectByTag("azghulkar001");
 int nHitA=GetCurrentHitPoints(oPC);
 int nHitB=GetCurrentHitPoints(oZar);
 effect eMeteor=EffectVisualEffect(VFX_FNF_METEOR_SWARM);
 effect eVis=EffectVisualEffect(VFX_IMP_FLAME_M);

 if (nHitA==1)
  nHitA=0;

 else
  nHitA=nHitA/2;

 if (nHitB==1)
  nHitB=0;

 else
  nHitB=nHitB/2;

 AssignCommand(oAzg,ActionCastFakeSpellAtObject(SPELL_METEOR_SWARM,oAzg));
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eMeteor,GetLocation(oAzg));
 ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(nHitA,DAMAGE_TYPE_FIRE),oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(nHitB,DAMAGE_TYPE_FIRE),oZar);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oZar);
 PlayVoiceChat(VOICE_CHAT_PAIN3,oPC);
 PlayVoiceChat(VOICE_CHAT_PAIN3,oZar);
}
