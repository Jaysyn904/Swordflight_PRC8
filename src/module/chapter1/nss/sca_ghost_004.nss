void main()
{
 object oPC=GetPCSpeaker();
 location lPC=GetLocation(oPC);
 //effect eTurn=EffectVisualEffect(VFX_FNF_MYSTICAL_EXPLOSION);
 effect eTurn=EffectVisualEffect(VFX_FNF_LOS_HOLY_30);

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eTurn,lPC);
 AssignCommand(oPC,ActionPlayAnimation(ANIMATION_FIREFORGET_VICTORY2,1.0,3.0));
 DecrementRemainingFeatUses(oPC,FEAT_TURN_UNDEAD);
 GiveXPToCreature(oPC,100);
 SetPlotFlag(OBJECT_SELF,FALSE);
 DelayCommand(2.0,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDeath(TRUE),OBJECT_SELF));
}
