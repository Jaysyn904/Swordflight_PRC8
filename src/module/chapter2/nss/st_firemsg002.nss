void main()
{
 object oPC=GetEnteringObject();
 effect eFireHit=EffectDamage(d3(2),DAMAGE_TYPE_FIRE);
 effect eFireVis=EffectVisualEffect(VFX_IMP_FLAME_S);

 if (GetIsPC(oPC))
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eFireHit,oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eFireVis,oPC);
   AssignCommand(oPC,SpeakString("You get a little too close to the flames."));
  }
}
