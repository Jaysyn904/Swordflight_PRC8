void ApplyProtection(object oRock)
 {
  effect eSlash=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_SLASHING,100));
  effect ePierce=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_PIERCING,100));
  effect eBludgeon=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_BLUDGEONING,100));
  effect eAcid=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_ACID,100));
  effect eCold=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_COLD,100));
  effect eElectrical=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_ELECTRICAL,100));
  effect eFire=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_FIRE,100));
  effect eMagical=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_MAGICAL,100));
  effect eNegative=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_NEGATIVE,100));
  effect eSonic=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_SONIC,100));

  effect ePositive=ExtraordinaryEffect(EffectDamageImmunityDecrease(DAMAGE_TYPE_POSITIVE,100));
  effect eDivine=ExtraordinaryEffect(EffectDamageImmunityDecrease(DAMAGE_TYPE_DIVINE,100));



  ApplyEffectToObject(DURATION_TYPE_PERMANENT,eSlash,oRock);
  ApplyEffectToObject(DURATION_TYPE_PERMANENT,ePierce,oRock);
  ApplyEffectToObject(DURATION_TYPE_PERMANENT,eBludgeon,oRock);
  ApplyEffectToObject(DURATION_TYPE_PERMANENT,eAcid,oRock);
  ApplyEffectToObject(DURATION_TYPE_PERMANENT,eCold,oRock);
  ApplyEffectToObject(DURATION_TYPE_PERMANENT,eElectrical,oRock);
  ApplyEffectToObject(DURATION_TYPE_PERMANENT,eFire,oRock);
  ApplyEffectToObject(DURATION_TYPE_PERMANENT,eMagical,oRock);
  ApplyEffectToObject(DURATION_TYPE_PERMANENT,eNegative,oRock);
  ApplyEffectToObject(DURATION_TYPE_PERMANENT,eSonic,oRock);
  ApplyEffectToObject(DURATION_TYPE_PERMANENT,ePositive,oRock);
  ApplyEffectToObject(DURATION_TYPE_PERMANENT,eDivine,oRock);
 }
void main()
{
 int nUser=GetUserDefinedEventNumber();

 if (nUser==100)
  {
   ApplyProtection(OBJECT_SELF);
  }
}
