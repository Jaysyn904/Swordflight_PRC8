void main()
{
 object oPC=GetPCSpeaker();
 effect eVis=EffectVisualEffect(VFX_IMP_HARM);
 effect eHitA=EffectDamage(d8(8),DAMAGE_TYPE_NEGATIVE);
 effect eHitB=EffectDamage(d8(8));
 effect eHitC=SupernaturalEffect(EffectNegativeLevel(1));
 int nSpecial=GetLocalInt(OBJECT_SELF,"SPECIALMODIFIER");

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitA,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitB,oPC);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eHitC,oPC);

 if (nSpecial > 0)
  {
   SetLocalInt(OBJECT_SELF,"SPECIALMODIFIER",nSpecial-1);
  }
}
