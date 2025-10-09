effect eFireImm=ExtraordinaryEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_FIRE,100));
effect eSlow=ExtraordinaryEffect(EffectMovementSpeedDecrease(33));
effect eAtthit=ExtraordinaryEffect(EffectAttackDecrease(2));
effect eDexhit=ExtraordinaryEffect(EffectAbilityDecrease(ABILITY_DEXTERITY,2));
effect eVis=EffectVisualEffect(VFX_DUR_GLOBE_MINOR);

void CheckEffect(object oTarget)
{
 int nActiveA=0;
 int nActiveB=0;
 int nActiveC=0;
 effect eCheck=GetFirstEffect(oTarget);

 while (GetIsEffectValid(eCheck))
  {
   if (GetEffectType(eCheck)==EFFECT_TYPE_MOVEMENT_SPEED_DECREASE
       && GetEffectSubType(eCheck)==SUBTYPE_EXTRAORDINARY)
    {
     nActiveA=1;
    }

   if (GetEffectType(eCheck)==EFFECT_TYPE_ATTACK_DECREASE
       && GetEffectSubType(eCheck)==SUBTYPE_EXTRAORDINARY)
    {
     nActiveB=1;
    }

   if (GetEffectType(eCheck)==EFFECT_TYPE_ABILITY_DECREASE
       && GetEffectSubType(eCheck)==SUBTYPE_EXTRAORDINARY)
    {
     nActiveC=1;
    }

   eCheck=GetNextEffect(oTarget);
  }

 if (nActiveA==0)
  {
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eSlow,oTarget);
  }

 if (nActiveB==0)
  {
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eAtthit,oTarget);
  }

 if (nActiveC==0)
  {
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eDexhit,oTarget);
  }
}

void main()
{
 object oPC=GetFirstPC();
 object oFam=GetAssociate(ASSOCIATE_TYPE_FAMILIAR,oPC);
 object oComp=GetAssociate(ASSOCIATE_TYPE_ANIMALCOMPANION,oPC);
 object oSummon=GetAssociate(ASSOCIATE_TYPE_SUMMONED,oPC);
 object oHenchA=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,1);
 object oHenchB=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,2);
 int nUW=GetLocalInt(oPC,"UNDERWATER");
 object oItemA=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,oPC);
 object oItemB=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,oHenchA);
 object oItemC=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,oHenchB);

 if (nUW==FALSE)
  return;

 CheckEffect(oPC);

 if (GetIsObjectValid(oFam))
  {
   CheckEffect(oFam);
  }

 if (GetIsObjectValid(oComp))
  {
   CheckEffect(oComp);
  }

 if (GetIsObjectValid(oFam))
  {
   CheckEffect(oSummon);
  }

 if (GetIsObjectValid(oHenchA))
  {
   CheckEffect(oHenchA);
  }

 if (GetIsObjectValid(oHenchB))
  {
   CheckEffect(oHenchB);
  }

 if (GetWeaponRanged(oItemA))
  {
   AssignCommand(oPC,ClearAllActions());
   FloatingTextStringOnCreature("Missile weapons cannot be used effectively underwater.",oPC);
   DelayCommand(0.1,AssignCommand(oPC,ActionUnequipItem(oItemA)));
  }

 if (GetWeaponRanged(oItemB))
  {
   AssignCommand(oHenchA,ClearAllActions());
   FloatingTextStringOnCreature("Missile weapons cannot be used effectively underwater.",oHenchA);
   DelayCommand(0.1,AssignCommand(oHenchA,ActionUnequipItem(oItemB)));
  }

 if (GetWeaponRanged(oItemC))
  {
   AssignCommand(oHenchB,ClearAllActions());
   FloatingTextStringOnCreature("Missile weapons cannot be used effectively underwater.",oHenchB);
   DelayCommand(0.1,AssignCommand(oHenchB,ActionUnequipItem(oItemC)));
  }
}
