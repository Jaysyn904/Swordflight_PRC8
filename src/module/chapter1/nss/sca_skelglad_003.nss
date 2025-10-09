void main()
{
 object oPC=GetPCSpeaker();
 location lPC=GetLocation(oPC);
 location lSkel=GetLocation(OBJECT_SELF);
 //effect eTurn=EffectVisualEffect(VFX_FNF_MYSTICAL_EXPLOSION);
 effect eTurn=EffectVisualEffect(VFX_FNF_DISPEL_GREATER);

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eTurn,lPC);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eTurn,lSkel);
 GiveXPToCreature(oPC,200); //175
 DelayCommand(2.0,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDeath(TRUE),OBJECT_SELF));
}
