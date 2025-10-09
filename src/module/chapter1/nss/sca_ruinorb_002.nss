void main()
{
 object oPC=GetPCSpeaker();
 int nAttempt=GetLocalInt(OBJECT_SELF,"ATTEMPT")+1;
 int nXP=60/nAttempt;
 string sNum=GetStringRight(GetTag(OBJECT_SELF),3);
 string sKey="ruinkey"+sNum;
 effect ePain=EffectDamage(d3());
 int nRnd=Random(3);

 ApplyEffectToObject(DURATION_TYPE_INSTANT,ePain,oPC);

 CreateItemOnObject(sKey,oPC);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);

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
