void main()
{
 object oPC=GetLastAttacker();
 object oWeapon=GetLastWeaponUsed(oPC);
 int iWeapon=GetBaseItemType(oWeapon);
 effect eUnlock=EffectVisualEffect(VFX_IMP_KNOCK);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nXP=175;

 if (nDone==TRUE)
  return;

 /*if (!GetIsPC(oPC))
  return;*/


 if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_BASTARD_SWORD,oPC) && iWeapon==BASE_ITEM_BASTARDSWORD)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_BATTLE_AXE,oPC) && iWeapon==BASE_ITEM_BATTLEAXE)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_CLUB,oPC) && iWeapon==BASE_ITEM_CLUB)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_DAGGER,oPC) && iWeapon==BASE_ITEM_DAGGER)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_DART,oPC) && iWeapon==BASE_ITEM_DART)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_DIRE_MACE,oPC) && iWeapon==BASE_ITEM_DIREMACE)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_DOUBLE_AXE,oPC) && iWeapon==BASE_ITEM_DOUBLEAXE)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_DWAXE,oPC) && iWeapon==BASE_ITEM_DWARVENWARAXE)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_GREAT_AXE,oPC) && iWeapon==BASE_ITEM_GREATAXE)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_GREAT_SWORD,oPC) && iWeapon==BASE_ITEM_GREATSWORD)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_HALBERD,oPC) && iWeapon==BASE_ITEM_HALBERD)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_HAND_AXE,oPC) && iWeapon==BASE_ITEM_HANDAXE)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_HEAVY_CROSSBOW,oPC) && iWeapon==BASE_ITEM_HEAVYCROSSBOW)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_HEAVY_FLAIL,oPC) && iWeapon==BASE_ITEM_HEAVYFLAIL)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_KAMA,oPC) && iWeapon==BASE_ITEM_KAMA)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_KATANA,oPC) && iWeapon==BASE_ITEM_KATANA)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_KUKRI,oPC) && iWeapon==BASE_ITEM_KUKRI)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_LIGHT_CROSSBOW,oPC) && iWeapon==BASE_ITEM_LIGHTCROSSBOW)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_LIGHT_FLAIL,oPC) && iWeapon==BASE_ITEM_LIGHTFLAIL)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_LIGHT_HAMMER,oPC) && iWeapon==BASE_ITEM_LIGHTHAMMER)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_LIGHT_MACE,oPC) && iWeapon==BASE_ITEM_LIGHTMACE)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_LONG_SWORD,oPC) && iWeapon==BASE_ITEM_LONGSWORD)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_LONGBOW,oPC) && iWeapon==BASE_ITEM_LONGBOW)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_MORNING_STAR,oPC) && iWeapon==BASE_ITEM_MORNINGSTAR)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_RAPIER,oPC) && iWeapon==BASE_ITEM_RAPIER)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_SCIMITAR,oPC) && iWeapon==BASE_ITEM_SCIMITAR)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_SCYTHE,oPC) && iWeapon==BASE_ITEM_SCYTHE)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_SHORT_SWORD,oPC) && iWeapon==BASE_ITEM_SHORTSWORD)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_SHORTBOW,oPC) && iWeapon==BASE_ITEM_SHORTBOW)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_SHURIKEN,oPC) && iWeapon==BASE_ITEM_SHURIKEN)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_SICKLE,oPC) && iWeapon==BASE_ITEM_SICKLE)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_SLING,oPC) && iWeapon==BASE_ITEM_SLING)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_SPEAR,oPC) && iWeapon==BASE_ITEM_SHORTSPEAR)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_STAFF,oPC) && iWeapon==BASE_ITEM_QUARTERSTAFF)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_THROWING_AXE,oPC) && iWeapon==BASE_ITEM_THROWINGAXE)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_TRIDENT,oPC) && iWeapon==BASE_ITEM_TRIDENT)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_TWO_BLADED_SWORD,oPC) && iWeapon==BASE_ITEM_TWOBLADEDSWORD)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_WAR_HAMMER,oPC) && iWeapon==BASE_ITEM_WARHAMMER)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_WHIP,oPC) && iWeapon==BASE_ITEM_WHIP)
  {
   SetLocked(OBJECT_SELF,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
   SendMessageToPC(oPC,"The drawer unlocks.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetIsPC(oPC))
    GiveXPToCreature(oPC,nXP);
  }
}
