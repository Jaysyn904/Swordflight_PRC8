void main()
{
 object oPC=GetPCSpeaker();

 effect ePain=EffectDamage(d8());
 int nRnd=Random(3);

 ApplyEffectToObject(DURATION_TYPE_INSTANT,ePain,oPC);

  switch (nRnd)
  {
   case 0:
   AssignCommand(oPC,PlayVoiceChat(VOICE_CHAT_PAIN1,oPC));
   break;

   case 1:
   AssignCommand(oPC,PlayVoiceChat(VOICE_CHAT_PAIN2,oPC));
   break;

   case 2:
   AssignCommand(oPC,PlayVoiceChat(VOICE_CHAT_PAIN3,oPC));
   break;
  }
}
