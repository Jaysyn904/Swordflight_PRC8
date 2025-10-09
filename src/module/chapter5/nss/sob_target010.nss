void main()
{
 object oPC=GetLastAttacker();
 object oWeapon=GetLastWeaponUsed(oPC);
 int iWeapon=GetBaseItemType(oWeapon);
 effect eUnlock=EffectVisualEffect(VFX_IMP_KNOCK);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nXP=175;
 object oChest=GetObjectByTag("pl_orcweapon005");
 int nAlign=GetAlignmentGoodEvil(oPC);

 if (nDone==TRUE)
  return;

 if (GetHasFeat(FEAT_WEAPON_FOCUS_LONGBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LONGBOW,oPC))
   {
    if (iWeapon==BASE_ITEM_LONGBOW)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
      CreateItemOnObject("orcbowl005",oChest);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }
   }

 if (GetHasFeat(FEAT_WEAPON_FOCUS_SHORTBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SHORTBOW,oPC))
  {
   if (iWeapon==BASE_ITEM_SHORTBOW)
    {
     SetLocked(OBJECT_SELF,FALSE);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
     SendMessageToPC(oPC,"The door unlocks.");
     SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
     CreateItemOnObject("orcbows005",oChest);

     if (GetIsPC(oPC))
      GiveXPToCreature(oPC,nXP);
    }
  }

  if (GetHasFeat(FEAT_WEAPON_FOCUS_HEAVY_CROSSBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_HEAVY_CROSSBOW,oPC))
   {
    if (iWeapon==BASE_ITEM_HEAVYCROSSBOW)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
      CreateItemOnObject("orcxbowh005",oChest);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }
   }

 if (GetHasFeat(FEAT_WEAPON_FOCUS_LIGHT_CROSSBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LIGHT_CROSSBOW,oPC))
   {
    if (iWeapon==BASE_ITEM_LIGHTCROSSBOW)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
      CreateItemOnObject("orcxbowl005",oChest);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }
   }

 if (GetHasFeat(FEAT_WEAPON_FOCUS_SLING,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SLING,oPC))
   {
    if (iWeapon==BASE_ITEM_SLING)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
      CreateItemOnObject("orcsling005",oChest);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }
   }

 if (GetHasFeat(FEAT_WEAPON_FOCUS_THROWING_AXE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_THROWING_AXE,oPC))
   {
    if (iWeapon==BASE_ITEM_THROWINGAXE)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
      CreateItemOnObject("blkravenaxe005",oChest,50);
      CreateItemOnObject("blkravenaxe005",oChest,50);
      CreateItemOnObject("blkravenaxe005",oChest,50);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }
   }

 if (GetHasFeat(FEAT_WEAPON_FOCUS_DART,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_DART,oPC))
   {
    if (iWeapon==BASE_ITEM_DART)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
      CreateItemOnObject("icedart005",oChest,50);
      CreateItemOnObject("icedart005",oChest,50);
      CreateItemOnObject("icedart005",oChest,50);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }
   }

 if (GetHasFeat(FEAT_WEAPON_FOCUS_SHURIKEN,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SHURIKEN,oPC))
   {
    if (iWeapon==BASE_ITEM_SHURIKEN)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

      if (nAlign==ALIGNMENT_EVIL)
       {
        CreateItemOnObject("manytalon005",oChest,50);
        CreateItemOnObject("manytalon005",oChest,50);
        CreateItemOnObject("manytalon005",oChest,50);
       }

      else
       {
        CreateItemOnObject("ojydostar005",oChest,50);
        CreateItemOnObject("ojydostar005",oChest,50);
        CreateItemOnObject("ojydostar005",oChest,50);
       }

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }
   }
}
