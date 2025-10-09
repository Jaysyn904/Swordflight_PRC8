void main()
{
 object oPC=GetPCSpeaker();
 effect eDark=ExtraordinaryEffect(EffectVisualEffect(VFX_DUR_DARKNESS));

 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eDark,oPC,300.0);

 //effect eBlind=ExtraordinaryEffect(EffectBlindness());
 //ApplyEffectToObject(DURATION_TYPE_PERMANENT,eBlind,oPC); //Doesn't work, screen stays "blind" after area transition.
 //FadeToBlack(oPC); //Doesn't work, blacks out conversation window too
}
