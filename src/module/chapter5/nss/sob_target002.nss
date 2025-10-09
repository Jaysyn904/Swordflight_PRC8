void main()
{
 object oPC=GetLastAttacker();
 object oWeapon=GetLastWeaponUsed(oPC);
 int iWeapon=GetBaseItemType(oWeapon);
 effect eUnlock=EffectVisualEffect(VFX_IMP_KNOCK);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nXP=175;
 object oChest=GetObjectByTag("pl_orcweapon001");

 if (nDone==TRUE)
  return;

 if (GetHasFeat(FEAT_WEAPON_FOCUS_WAR_HAMMER,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_WAR_HAMMER,oPC))
   {
    if (iWeapon==BASE_ITEM_WARHAMMER)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
      CreateItemOnObject("orchamrw005",oChest);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }
   }

 if (GetHasFeat(FEAT_WEAPON_FOCUS_DIRE_MACE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_DIRE_MACE,oPC))
  {
   if (iWeapon==BASE_ITEM_DIREMACE)
    {
     SetLocked(OBJECT_SELF,FALSE);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
     SendMessageToPC(oPC,"The door unlocks.");
     SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
     CreateItemOnObject("orcmaced005",oChest);

     if (GetIsPC(oPC))
      GiveXPToCreature(oPC,nXP);
    }
  }

  if (GetHasFeat(FEAT_WEAPON_FOCUS_HEAVY_FLAIL,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_HEAVY_FLAIL,oPC))
   {
    if (iWeapon==BASE_ITEM_HEAVYFLAIL)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
      CreateItemOnObject("orcflailh005",oChest);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }
   }

 if (GetHasFeat(FEAT_WEAPON_FOCUS_LIGHT_FLAIL,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LIGHT_FLAIL,oPC))
   {
    if (iWeapon==BASE_ITEM_LIGHTFLAIL)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
      CreateItemOnObject("orcflaill005",oChest);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }
   }

 if (GetHasFeat(FEAT_WEAPON_FOCUS_LIGHT_MACE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LIGHT_MACE,oPC))
   {
    if (iWeapon==BASE_ITEM_LIGHTMACE)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
      CreateItemOnObject("orcmace005",oChest);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }
   }

 if (GetHasFeat(FEAT_WEAPON_FOCUS_MORNING_STAR,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_MORNING_STAR,oPC))
   {
    if (iWeapon==BASE_ITEM_MORNINGSTAR)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
      CreateItemOnObject("orcmstar005",oChest);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }
   }

 if (GetHasFeat(FEAT_WEAPON_FOCUS_LIGHT_HAMMER,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LIGHT_HAMMER,oPC))
   {
    if (iWeapon==BASE_ITEM_LIGHTHAMMER)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
      CreateItemOnObject("orchamrl005",oChest);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }
   }

 if (GetHasFeat(FEAT_WEAPON_FOCUS_STAFF,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_STAFF,oPC))
   {
    if (iWeapon==BASE_ITEM_QUARTERSTAFF)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
      CreateItemOnObject("orcstaff005",oChest);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }
   }

 if (GetHasFeat(FEAT_WEAPON_FOCUS_CLUB,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_CLUB,oPC))
  {
   if (iWeapon==BASE_ITEM_CLUB)
    {
     SetLocked(OBJECT_SELF,FALSE);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
     SendMessageToPC(oPC,"The door unlocks.");
     SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
     CreateItemOnObject("orcclub005",oChest);

     if (GetIsPC(oPC))
      GiveXPToCreature(oPC,nXP);
    }
  }
}
