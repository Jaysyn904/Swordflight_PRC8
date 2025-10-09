void main()
{
 object oTarget=GetPCSpeaker();
 object oZapperA=GetNearestObjectByTag("pl_mforb003");
 object oZapperB=GetNearestObjectByTag("pl_mforb004");
 effect eBeamA=EffectBeam(VFX_BEAM_ODD,oZapperA,BODY_NODE_CHEST);
 effect eHitA=EffectDamage(d6(4));
 effect eBeamB=EffectBeam(VFX_BEAM_COLD,oZapperB,BODY_NODE_CHEST);
 effect eHitB=EffectDamage(d6(4),DAMAGE_TYPE_COLD);
 int nDone=GetLocalInt(OBJECT_SELF,"DONEB");
 int nXP=15+d10();

 AssignCommand(oZapperA,ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE));
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBeamA,oTarget,2.0);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitA,oTarget);
 DelayCommand(3.0,AssignCommand(oZapperA,ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE)));
 AssignCommand(oZapperB,ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE));
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBeamB,oTarget,2.0);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitB,oTarget);
 DelayCommand(3.0,AssignCommand(oZapperB,ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE)));

 if (nDone==FALSE)
  {
   GiveXPToCreature(oTarget,nXP);
   SetLocalInt(OBJECT_SELF,"DONEB",TRUE);
  }
}
