void main()
{
 object oPC=GetPCSpeaker();
 int nAlign=GetLawChaosValue(oPC);
 effect eVis=EffectVisualEffect(VFX_FNF_DISPEL_GREATER);

 if (nAlign==0)
  {
   GiveXPToCreature(oPC,3);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly chaotic alignment.");
  }

 AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,1);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,GetLocation(OBJECT_SELF));
 //PlayVoiceChat(VOICE_CHAT_PAIN1,oPC);
 GiveXPToCreature(oPC,50);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
