void main()
{
 object oPC=GetLastAttacker();
 object oWeapon=GetLastWeaponUsed(oPC);
 int iWeapon=GetBaseItemType(oWeapon);
 effect eUnlock=EffectVisualEffect(VFX_IMP_KNOCK);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nXP=150;

 if (nDone==TRUE)
  return;

 if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_WAR_HAMMER,oPC) && iWeapon==BASE_ITEM_WARHAMMER)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_DIRE_MACE,oPC) && iWeapon==BASE_ITEM_DIREMACE)
    {
     SetLocked(OBJECT_SELF,FALSE);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
     SendMessageToPC(oPC,"The door unlocks.");
     SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

     if (GetIsPC(oPC))
      GiveXPToCreature(oPC,nXP);
    }

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_HEAVY_FLAIL,oPC) && iWeapon==BASE_ITEM_HEAVYFLAIL)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_LIGHT_FLAIL,oPC) && iWeapon==BASE_ITEM_LIGHTFLAIL)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_LIGHT_MACE,oPC) && iWeapon==BASE_ITEM_LIGHTMACE)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_MORNING_STAR,oPC) && iWeapon==BASE_ITEM_MORNINGSTAR)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_LIGHT_HAMMER,oPC) && iWeapon==BASE_ITEM_LIGHTHAMMER)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_STAFF,oPC) && iWeapon==BASE_ITEM_QUARTERSTAFF)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_CLUB,oPC) && iWeapon==BASE_ITEM_CLUB)
    {
     SetLocked(OBJECT_SELF,FALSE);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
     SendMessageToPC(oPC,"The door unlocks.");
     SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

     if (GetIsPC(oPC))
      GiveXPToCreature(oPC,nXP);
    }
}
