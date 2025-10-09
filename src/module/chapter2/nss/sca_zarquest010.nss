void main()
{
 object oSelf=OBJECT_SELF;
 //effect eGlow=EffectVisualEffect(VFX_DUR_GLOW_LIGHT_BLUE);
 effect eHit=EffectVisualEffect(VFX_COM_HIT_ELECTRICAL);

 //ActionCastFakeSpellAtObject(SPELL_CALL_LIGHTNING,oTarg); //This appears to abort conversation
 ActionPauseConversation();
 ActionPlayAnimation(ANIMATION_LOOPING_CONJURE1,1.0,4.0);
 //ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eGlow,oSelf,4.0);
 DelayCommand(4.0,ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oSelf));
 ActionResumeConversation();
}
