const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser = GetUserDefinedEventNumber();
 effect eVisA=EffectVisualEffect(VFX_IMP_HOLY_AID);
 effect eVisB=EffectVisualEffect(VFX_DUR_MIND_AFFECTING_POSITIVE);
 effect eVisC=EffectVisualEffect(VFX_DUR_CESSATE_POSITIVE);
 effect eHP=EffectTemporaryHitpoints(1000);
 effect eAB=EffectAttackIncrease(3);
 effect eDR=EffectDamageReduction(12,DAMAGE_POWER_PLUS_SIX,600);
 effect eZap=EffectDamageShield(10,DAMAGE_BONUS_1d10,DAMAGE_TYPE_MAGICAL);

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisA,OBJECT_SELF);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eHP,OBJECT_SELF,360.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eAB,OBJECT_SELF,360.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eDR,OBJECT_SELF,360.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eVisB,OBJECT_SELF,360.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eVisC,OBJECT_SELF,360.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eZap,OBJECT_SELF,360.0);
  }
}
