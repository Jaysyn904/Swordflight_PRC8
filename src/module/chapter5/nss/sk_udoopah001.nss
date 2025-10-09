const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser = GetUserDefinedEventNumber();
 //effect eKill=SupernaturalEffect(EffectDeath());
 effect eBlastA=EffectVisualEffect(VFX_FNF_GREATER_RUIN);
 effect eBlastB=EffectVisualEffect(VFX_FNF_GAS_EXPLOSION_FIRE);
 effect eBlastC=EffectVisualEffect(VFX_FNF_GAS_EXPLOSION_NATURE);
 effect eBlastD=EffectVisualEffect(VFX_FNF_IMPLOSION);
 effect eBurstA=EffectVisualEffect(VFX_COM_CHUNK_RED_LARGE);
 location lOop=GetLocation(GetObjectByTag("wp_oopah001"));

 if (nUser==100)
  {
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eBlastA,lOop);
   DelayCommand(1.0,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eBlastB,lOop));
   DelayCommand(1.0,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eBlastC,lOop));
   DelayCommand(0.9,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eBlastD,lOop));
   DelayCommand(1.1,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eBurstA,lOop));
   DelayCommand(1.3,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eBurstA,lOop));
   DelayCommand(1.6,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eBurstA,lOop));
   DelayCommand(1.9,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eBurstA,lOop));
   PlayVoiceChat(VOICE_CHAT_DEATH);
   DestroyObject(OBJECT_SELF,2.0);
   //DelayCommand(0.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,eKill,OBJECT_SELF));
  }
}
