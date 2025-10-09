void main()
{
 object oPC=GetLastAttacker();
 effect eHit=EffectDamage(d4(),DAMAGE_TYPE_ELECTRICAL);
 effect eVis=EffectVisualEffect(VFX_IMP_LIGHTNING_S);

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);

 switch (d3())
  {
   case 1:
   PlayVoiceChat(VOICE_CHAT_PAIN1,oPC);
   break;

   case 2:
   PlayVoiceChat(VOICE_CHAT_PAIN2,oPC);
   break;

   case 3:
   PlayVoiceChat(VOICE_CHAT_PAIN3,oPC);
   break;
  }

 SpeakString("The magical energies of this door can jolt attackers.");
}
