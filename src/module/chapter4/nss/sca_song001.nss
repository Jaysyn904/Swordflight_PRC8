void main()
{
 object oPC=GetPCSpeaker();
 effect eSong=EffectVisualEffect(VFX_DUR_BARD_SONG);

 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSong,oPC,4.0);
}
