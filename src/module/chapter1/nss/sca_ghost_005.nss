void main()
{
 object oPC=GetPCSpeaker();
 location lPC=GetLocation(oPC);
 location lSelf=GetLocation(OBJECT_SELF);
 //effect eTurn=EffectVisualEffect(VFX_FNF_MYSTICAL_EXPLOSION);
 effect eTurn=EffectVisualEffect(VFX_FNF_DISPEL_GREATER);

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eTurn,lPC);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eTurn,lSelf);
 GiveXPToCreature(oPC,100);
 SetPlotFlag(OBJECT_SELF,FALSE);
 DelayCommand(2.0,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDeath(TRUE),OBJECT_SELF));
}
