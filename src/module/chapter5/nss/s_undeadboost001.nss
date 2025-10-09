void main()
{
 object oSummon=GetAssociate(ASSOCIATE_TYPE_SUMMONED,OBJECT_SELF);
 effect eArmorA=SupernaturalEffect(EffectACIncrease(20,AC_SHIELD_ENCHANTMENT_BONUS));
 effect eHaste=SupernaturalEffect(EffectHaste());
 effect eStr=SupernaturalEffect(EffectAbilityIncrease(ABILITY_STRENGTH,8));
 effect eDex=SupernaturalEffect(EffectAbilityIncrease(ABILITY_DEXTERITY,8));
 effect eCon=SupernaturalEffect(EffectAbilityIncrease(ABILITY_CONSTITUTION,8));
 effect eRegen=SupernaturalEffect(EffectRegenerate(1,6.0));
 effect eAttack=SupernaturalEffect(EffectAttackIncrease(2));
 effect eZap=SupernaturalEffect(EffectDamageIncrease(DAMAGE_BONUS_1d4,DAMAGE_TYPE_NEGATIVE));
 effect eArmorB=SupernaturalEffect(EffectACIncrease(5,AC_DODGE_BONUS));
 effect eHP=EffectTemporaryHitpoints(150);

 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eArmorA,oSummon);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eHaste,oSummon);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eStr,oSummon);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eDex,oSummon);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eCon,oSummon);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eAttack,oSummon);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eRegen,oSummon);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eZap,oSummon);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eArmorB,oSummon);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eHP,oSummon);
}
