void main()
{
 object oPC=GetPCSpeaker();
 effect ePenalty=EffectDamage(d6(),DAMAGE_TYPE_DIVINE);
 effect eHit=EffectVisualEffect(VFX_IMP_DIVINE_STRIKE_HOLY);
 int nCount=GetLocalInt(OBJECT_SELF,"LOCKCOUNT");
 effect eUnlock=EffectVisualEffect(VFX_IMP_KNOCK);

 if (nCount==2)
  {
   SetLocalInt(OBJECT_SELF,"LOCKCOUNT",3);
   GiveXPToCreature(oPC,100);
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   //SpeakString("The chest unlocks!");
  }

 else
  {
   SetLocalInt(OBJECT_SELF,"LOCKCOUNT",0);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,ePenalty,oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
   PlayVoiceChat(VOICE_CHAT_PAIN2,oPC);
   //SpeakString("This is not the correct symbol. The puzzle has been reset now, and must be started from the beginning.");
  }
}
