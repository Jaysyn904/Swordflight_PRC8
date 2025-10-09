void main()
{
 object oPC=GetPCSpeaker();
 int nAlign=GetLawChaosValue(oPC);
 effect eDamage=EffectDamage(d4(),DAMAGE_TYPE_ELECTRICAL);
 effect eHit=EffectVisualEffect(VFX_COM_HIT_ELECTRICAL);



 if (nAlign==0)
  {
   GiveXPToCreature(oPC,3);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly chaotic alignment.");
  }

 AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,1);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
 PlayVoiceChat(VOICE_CHAT_PAIN1,oPC);
 GiveXPToCreature(oPC,50);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
