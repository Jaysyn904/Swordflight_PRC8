void main()
{
 object oPC=GetLastAttacker();
 object oWeapon=GetLastWeaponUsed(oPC);
 int iWeapon=GetBaseItemType(oWeapon);
 effect eUnlock=EffectVisualEffect(VFX_IMP_KNOCK);
 int nXP=175;
 object oGar=GetObjectByTag("garad001");
 int nAsc=GetAssociateType(oGar);
 object oDoor=GetObjectByTag("dr_tombb001");
 object oRuneA; //GetNearestObjectByTag("pl_tombb001",oPC,1);
 object oRuneB; //GetNearestObjectByTag("pl_tombb001",oPC,2);
 int nDone=GetLocalInt(oDoor,"ONCEDONE");
 string sID=GetTag(OBJECT_SELF);

 if (sID=="pl_tombb001")
   {
    oRuneA=GetObjectByTag("pl_tombb001");
    oRuneB=GetObjectByTag("pl_tombb002");
   }

 else if (sID=="pl_tombb002")
   {
    oRuneA=GetObjectByTag("pl_tombb002");
    oRuneB=GetObjectByTag("pl_tombb001");
   }

 if (nDone==TRUE)
  return;

 if (!GetIsPC(oPC))
  return;

 if (nAsc != ASSOCIATE_TYPE_HENCHMAN || GetDistanceBetween(oGar,oRuneB) > 7.0)
  {
   SpeakString("Garad needs to be positioned near the other Rune Stone for a strike to be useful.");
   return;
  }

 if(GetHasFeatEffect(FEAT_BARBARIAN_RAGE,oPC))
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_BASTARD_SWORD,oPC) && iWeapon==BASE_ITEM_BASTARDSWORD)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_BATTLE_AXE,oPC) && iWeapon==BASE_ITEM_BATTLEAXE)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_CLUB,oPC) && iWeapon==BASE_ITEM_CLUB)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_DAGGER,oPC) && iWeapon==BASE_ITEM_DAGGER)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_DART,oPC) && iWeapon==BASE_ITEM_DART)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_DIRE_MACE,oPC) && iWeapon==BASE_ITEM_DIREMACE)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_DOUBLE_AXE,oPC) && iWeapon==BASE_ITEM_DOUBLEAXE)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_DWAXE,oPC) && iWeapon==BASE_ITEM_DWARVENWARAXE)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_GREAT_AXE,oPC) && iWeapon==BASE_ITEM_GREATAXE)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_GREAT_SWORD,oPC) && iWeapon==BASE_ITEM_GREATSWORD)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_HALBERD,oPC) && iWeapon==BASE_ITEM_HALBERD)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_HAND_AXE,oPC) && iWeapon==BASE_ITEM_HANDAXE)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_HEAVY_CROSSBOW,oPC) && iWeapon==BASE_ITEM_HEAVYCROSSBOW)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_HEAVY_FLAIL,oPC) && iWeapon==BASE_ITEM_HEAVYFLAIL)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_KAMA,oPC) && iWeapon==BASE_ITEM_KAMA)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_KATANA,oPC) && iWeapon==BASE_ITEM_KATANA)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_KUKRI,oPC) && iWeapon==BASE_ITEM_KUKRI)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_LIGHT_CROSSBOW,oPC) && iWeapon==BASE_ITEM_LIGHTCROSSBOW)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_LIGHT_FLAIL,oPC) && iWeapon==BASE_ITEM_LIGHTFLAIL)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_LIGHT_HAMMER,oPC) && iWeapon==BASE_ITEM_LIGHTHAMMER)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_LIGHT_MACE,oPC) && iWeapon==BASE_ITEM_LIGHTMACE)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_LONG_SWORD,oPC) && iWeapon==BASE_ITEM_LONGSWORD)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_LONGBOW,oPC) && iWeapon==BASE_ITEM_LONGBOW)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_MORNING_STAR,oPC) && iWeapon==BASE_ITEM_MORNINGSTAR)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_RAPIER,oPC) && iWeapon==BASE_ITEM_RAPIER)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_SCIMITAR,oPC) && iWeapon==BASE_ITEM_SCIMITAR)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_SCYTHE,oPC) && iWeapon==BASE_ITEM_SCYTHE)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_SHORT_SWORD,oPC) && iWeapon==BASE_ITEM_SHORTSWORD)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_SHORTBOW,oPC) && iWeapon==BASE_ITEM_SHORTBOW)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_SHURIKEN,oPC) && iWeapon==BASE_ITEM_SHURIKEN)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_SICKLE,oPC) && iWeapon==BASE_ITEM_SICKLE)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_SICKLE,oPC) && iWeapon==BASE_ITEM_SICKLE)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_SPEAR,oPC) && iWeapon==BASE_ITEM_SHORTSPEAR)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_STAFF,oPC) && iWeapon==BASE_ITEM_QUARTERSTAFF)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_THROWING_AXE,oPC) && iWeapon==BASE_ITEM_THROWINGAXE)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_TRIDENT,oPC) && iWeapon==BASE_ITEM_TRIDENT)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_TWO_BLADED_SWORD,oPC) && iWeapon==BASE_ITEM_TWOBLADEDSWORD)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_WAR_HAMMER,oPC) && iWeapon==BASE_ITEM_WARHAMMER)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_WHIP,oPC) && iWeapon==BASE_ITEM_WHIP)
  {
   AssignCommand(oGar,ClearAllActions());
   AssignCommand(oGar,ActionAttack(oRuneB));
   SetLocked(oDoor,FALSE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor);
   SendMessageToPC(oPC,"The door unlocks.");
   SetLocalInt(oDoor,"ONCEDONE",TRUE);
   GiveXPToCreature(oPC,nXP);
  }

 else
  {
   SendMessageToPC(oPC,"You do not have the talents needed to activate the rune's magic.");
  }
}
