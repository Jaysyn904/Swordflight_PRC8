void main()
{
 object oPC=GetPCSpeaker();
 effect eHit=EffectDamage(d4(),DAMAGE_TYPE_BLUDGEONING);
 effect eAcid=EffectDamage(d4(),DAMAGE_TYPE_ACID);
 int nReflex=ReflexSave(oPC,20,SAVING_THROW_TYPE_ACID);
 location lSpawn=GetLocation(OBJECT_SELF);

 if (nReflex >= 1)
  {
   SpeakString("Reflex Success: you evade the slime's first strike.");
   GiveXPToCreature(oPC,18);
   CreateObject(OBJECT_TYPE_CREATURE,"sewerslime001",lSpawn,TRUE);
   SetPlotFlag(OBJECT_SELF,FALSE);
   DestroyObject(OBJECT_SELF);
  }

 else
  {
   SpeakString("Reflex Failure: you fail to evade the slime's first strike.");
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eAcid,oPC);
   PlayVoiceChat(VOICE_CHAT_PAIN2,oPC);
   CreateObject(OBJECT_TYPE_CREATURE,"sewerslime001",lSpawn,TRUE);
   SetPlotFlag(OBJECT_SELF,FALSE);
   DestroyObject(OBJECT_SELF);
  }
}
