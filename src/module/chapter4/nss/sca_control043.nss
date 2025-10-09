void main()
{
 object oTarget=GetPCSpeaker();
 object oZapper=GetNearestObjectByTag("pl_mforb001");
 effect eBeam=EffectBeam(VFX_BEAM_ODD,oZapper,BODY_NODE_CHEST);
 effect eHit=EffectDamage(d6(4));
 int nDone=GetLocalInt(OBJECT_SELF,"DONEA");
 int nXP=45+d6();

 AssignCommand(oZapper,ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE));
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBeam,oTarget,2.0);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oTarget);
 DelayCommand(3.0,AssignCommand(oZapper,ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE)));

 if (nDone==FALSE)
  {
   GiveXPToCreature(oTarget,nXP);
   SetLocalInt(OBJECT_SELF,"DONEA",TRUE);
  }
}
