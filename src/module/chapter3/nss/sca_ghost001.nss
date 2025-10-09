void main()
{
 object oPC=GetPCSpeaker();
 effect eVis=EffectVisualEffect(VFX_IMP_HARM);
 //effect eHitA=EffectDamage(d8(8),DAMAGE_TYPE_NEGATIVE);
 //effect eHitB=EffectDamage(d8(8));
 //effect eHitC=EffectNegativeLevel(1);
 int nDone=GetLocalInt(OBJECT_SELF,"REWARDDONE");

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,OBJECT_SELF);

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,75);
   SetLocalInt(OBJECT_SELF,"REWARDDONE",TRUE);
  }
}
