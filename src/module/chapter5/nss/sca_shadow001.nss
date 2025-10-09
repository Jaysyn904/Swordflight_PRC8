void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");
 int nRndA=d4(3);
 int nRndB=d4();
 effect eDamA=EffectDamage(nRndA,DAMAGE_TYPE_NEGATIVE);
 effect eDamB=EffectDamage(nRndB,DAMAGE_TYPE_MAGICAL);
 effect eHit=EffectVisualEffect(VFX_IMP_NEGATIVE_ENERGY);
 effect eDrn=SupernaturalEffect(EffectNegativeLevel(1));

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamA,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamB,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);

 if (FortitudeSave(oPC,19,SAVING_THROW_TYPE_NEGATIVE) < 1)
  ApplyEffectToObject(DURATION_TYPE_PERMANENT,eDrn,oPC);

 if (nXP > 50)
  SetLocalInt(OBJECT_SELF,"MYXP",nXP-25);
}
