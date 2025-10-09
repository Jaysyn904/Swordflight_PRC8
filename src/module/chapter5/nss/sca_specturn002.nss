void main()
{
 object oPC=GetPCSpeaker();
 location lPC=GetLocation(oPC);
 effect eTurn=EffectVisualEffect(VFX_FNF_LOS_HOLY_30);
 effect eUnlock=EffectVisualEffect(VFX_IMP_KNOCK);

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eTurn,lPC);
 AssignCommand(oPC,ActionPlayAnimation(ANIMATION_FIREFORGET_STEAL,1.0,3.0));
 DecrementRemainingFeatUses(oPC,FEAT_TURN_UNDEAD);
 GiveXPToCreature(oPC,150);
 SetLocked(OBJECT_SELF,FALSE);
 CreateItemOnObject("fairquest001",oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
