void main()
{
 object oPC=GetPCSpeaker();
 location lPC=GetLocation(oPC);
 effect eTurn=EffectVisualEffect(VFX_FNF_LOS_HOLY_30);
 int nLevel=GetHitDice(OBJECT_SELF);
 int nXP=(nLevel*2)+200+d10();

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eTurn,lPC);
 GiveXPToCreature(oPC,nXP);
 DelayCommand(2.0,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDeath(TRUE),OBJECT_SELF));

 if (GetHasFeat(FEAT_TURN_UNDEAD,oPC))
  DecrementRemainingFeatUses(oPC,FEAT_TURN_UNDEAD);
}
