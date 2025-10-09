void main()
{
 object oPC=GetPCSpeaker();
 int nAttempt=GetLocalInt(OBJECT_SELF,"ATTEMPT")+1;
 effect ePain=EffectDamage(d3());
 int nRnd=Random(3);

 ApplyEffectToObject(DURATION_TYPE_INSTANT,ePain,oPC);
 SetLocalInt(OBJECT_SELF,"ATTEMPT",nAttempt);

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
