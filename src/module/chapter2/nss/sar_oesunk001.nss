void ApplyWaterEffects(object oTarget, int nDuration, float fDuration)
 {
  effect eFireImm=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_FIRE,100));
  effect eSlow=ExtraordinaryEffect(EffectMovementSpeedDecrease(33));
  effect eAtthit=ExtraordinaryEffect(EffectAttackDecrease(2));
  effect eDexhit=ExtraordinaryEffect(EffectAbilityDecrease(ABILITY_DEXTERITY,2));
  effect eVis=EffectVisualEffect(VFX_DUR_GLOBE_MINOR);
  object oWeapon=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,oTarget);
  object oTorch=GetItemInSlot(INVENTORY_SLOT_LEFTHAND,oTarget);

  ApplyEffectToObject(nDuration,eFireImm,oTarget,fDuration);
  ApplyEffectToObject(nDuration,eSlow,oTarget,fDuration);
  ApplyEffectToObject(nDuration,eAtthit,oTarget,fDuration);
  ApplyEffectToObject(nDuration,eDexhit,oTarget,fDuration);
  ApplyEffectToObject(nDuration,eVis,oTarget,fDuration);

  if (GetWeaponRanged(oWeapon) || GetBaseItemType(oWeapon)==BASE_ITEM_TORCH)
   {
    AssignCommand(oTarget,ActionUnequipItem(oWeapon));
   }

  if (GetBaseItemType(oTorch)==BASE_ITEM_TORCH)
   {
    AssignCommand(oTarget,ActionUnequipItem(oTorch));
   }
 }

void main()
{
 object oEnter=GetEnteringObject();

 if (GetLocalInt(oEnter,"UNDERWATER")==TRUE)
  return;

 if (GetIsPC(oEnter) || GetAssociateType(oEnter) != ASSOCIATE_TYPE_NONE)
  {
   ApplyWaterEffects(oEnter,DURATION_TYPE_PERMANENT,0.0);
   SetLocalInt(oEnter,"UNDERWATER",TRUE);
  }
}
