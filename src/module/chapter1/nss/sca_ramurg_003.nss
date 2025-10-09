void main()
{
 object oPC=GetPCSpeaker();
 location lPC=GetLocation(oPC);
 effect eTurn=EffectVisualEffect(VFX_FNF_LOS_HOLY_30);

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eTurn,lPC);
 DecrementRemainingFeatUses(oPC,FEAT_TURN_UNDEAD);
 GiveXPToCreature(oPC,200);
 DelayCommand(2.0,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDeath(TRUE),OBJECT_SELF));
}
