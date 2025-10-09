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

 if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_LONGBOW,oPC) && iWeapon==BASE_ITEM_LONGBOW)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_SHORTBOW,oPC) && iWeapon==BASE_ITEM_SHORTBOW)
    {
     SetLocked(OBJECT_SELF,FALSE);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
     SendMessageToPC(oPC,"The door unlocks.");
     SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

     if (GetIsPC(oPC))
      GiveXPToCreature(oPC,nXP);
    }

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_HEAVY_CROSSBOW,oPC) && iWeapon==BASE_ITEM_HEAVYCROSSBOW)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_LIGHT_CROSSBOW,oPC) && iWeapon==BASE_ITEM_LIGHTCROSSBOW)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_SLING,oPC) && iWeapon==BASE_ITEM_SLING)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_THROWING_AXE,oPC) && iWeapon==BASE_ITEM_THROWINGAXE)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_DART,oPC) && iWeapon==BASE_ITEM_DART)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_SHURIKEN,oPC) && iWeapon==BASE_ITEM_SHURIKEN)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }
}
