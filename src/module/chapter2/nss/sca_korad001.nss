void main()
{
 object oPC=GetPCSpeaker();
 effect ePush=EffectKnockdown();
 effect eVis=EffectVisualEffect(VFX_DUR_MIND_AFFECTING_DISABLED);

 FadeToBlack(oPC,FADE_SPEED_FAST);
 DelayCommand(1.0,ApplyEffectToObject(DURATION_TYPE_TEMPORARY,ePush,oPC,10.0));
 DelayCommand(1.0,ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eVis,oPC,11.0));
 DelayCommand(2.0,FadeFromBlack(oPC,FADE_SPEED_SLOW));
}
