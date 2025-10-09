void main()
{
 object oPC=GetPCSpeaker();
 effect eBeamA=EffectBeam(VFX_BEAM_LIGHTNING,OBJECT_SELF,BODY_NODE_CHEST);
 effect eDamageA=EffectDamage(d6(6),DAMAGE_TYPE_ELECTRICAL);
 effect eDamageB=EffectDamage(d4(4));

 DelayCommand(3.0,ActionCastSpellAtObject(SPELL_BALL_LIGHTNING,oPC,METAMAGIC_ANY,TRUE));
 DelayCommand(3.0,ActionCastSpellAtLocation(SPELL_SCINTILLATING_SPHERE,GetLocation(oPC),METAMAGIC_ANY,TRUE));
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBeamA,oPC,2.0);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageA,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageB,oPC);
 PlayVoiceChat(VOICE_CHAT_PAIN1,oPC);
 GiveXPToCreature(oPC,25);
 //SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
