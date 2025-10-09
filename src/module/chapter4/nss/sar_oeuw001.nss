#include "prc_inc_racial"

void ApplyWaterEffects(object oTarget, int nDuration, float fDuration)
 {
  effect eFireImm=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_FIRE,100));
  effect eSlow=ExtraordinaryEffect(EffectMovementSpeedDecrease(33));
  effect eAtthit=ExtraordinaryEffect(EffectAttackDecrease(2));
  effect eDexhit=ExtraordinaryEffect(EffectAbilityDecrease(ABILITY_DEXTERITY,2));
  //effect eVis=EffectVisualEffect(VFX_DUR_GLOBE_MINOR);
  object oWeapon=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,oTarget);
  object oTorch=GetItemInSlot(INVENTORY_SLOT_LEFTHAND,oTarget);

  ApplyEffectToObject(nDuration,eFireImm,oTarget,fDuration);
  ApplyEffectToObject(nDuration,eSlow,oTarget,fDuration);
  ApplyEffectToObject(nDuration,eAtthit,oTarget,fDuration);
  ApplyEffectToObject(nDuration,eDexhit,oTarget,fDuration);
  //ApplyEffectToObject(nDuration,eVis,oTarget,fDuration);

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
 object oArea=OBJECT_SELF;
 int nRace=MyPRCGetRacialType(oEnter);

 if (GetLocalInt(oEnter,"UNDERWATER")==TRUE)
  return;

 if (GetIsPC(oEnter) || GetAssociateType(oEnter) != ASSOCIATE_TYPE_NONE)
  {
   ApplyWaterEffects(oEnter,DURATION_TYPE_PERMANENT,0.0);
   DelayCommand(5.0,ExecuteScript("s_sunktimer001",oEnter));
   SetLocalInt(oEnter,"UNDERWATER",TRUE);

   if (GetIsPC(oEnter))
    {
     if (nRace==RACIAL_TYPE_CONSTRUCT || nRace==RACIAL_TYPE_ELEMENTAL || nRace==RACIAL_TYPE_UNDEAD)
       DelayCommand(3.0,FloatingTextStringOnCreature("You do not need to breathe in your current form and thus can spend as much time as you like here.",oEnter));

     else
      DelayCommand(3.0,FloatingTextStringOnCreature("You will only be able to hold your breath for a few minutes, after which you will begin to drown. You should strive to be out of this area before then.",oEnter));
    }
  }
}
