void main()
{
 object oPC=GetPCSpeaker();
 effect ePenalty=EffectDamage(d6(),DAMAGE_TYPE_DIVINE);
 effect eHit=EffectVisualEffect(VFX_IMP_DIVINE_STRIKE_HOLY);
 int nCount=GetLocalInt(OBJECT_SELF,"LOCKCOUNT");

 if (nCount==0)
  {
   SetLocalInt(OBJECT_SELF,"LOCKCOUNT",1);
   //SpeakString("You hear something click into place as you press this symbol, giving you confidence that you have selected the correct one.");
  }

 else
  {
   SetLocalInt(OBJECT_SELF,"LOCKCOUNT",0);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,ePenalty,oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
   PlayVoiceChat(VOICE_CHAT_PAIN1,oPC);
   //SpeakString("This is not the correct symbol. The puzzle has been reset now, and must be started from the beginning.");
  }
}
