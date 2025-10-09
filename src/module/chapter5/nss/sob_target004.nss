void main()
{
 object oPC=GetLastAttacker();
 object oWeapon=GetLastWeaponUsed(oPC);
 int iWeapon=GetBaseItemType(oWeapon);
 effect eUnlock=EffectVisualEffect(VFX_IMP_KNOCK);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nXP=175;
 object oChest=GetObjectByTag("pl_orcweapon002");

 if (nDone==TRUE)
  return;

 if (GetHasFeat(FEAT_WEAPON_FOCUS_GREAT_AXE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_GREAT_AXE,oPC))
   {
    if (iWeapon==BASE_ITEM_GREATAXE)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
      CreateItemOnObject("orcaxeg005",oChest);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }
   }

 if (GetHasFeat(FEAT_WEAPON_FOCUS_DOUBLE_AXE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_DOUBLE_AXE,oPC))
  {
   if (iWeapon==BASE_ITEM_DOUBLEAXE)
    {
     SetLocked(OBJECT_SELF,FALSE);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
     SendMessageToPC(oPC,"The door unlocks.");
     SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
     CreateItemOnObject("orcaxedd005",oChest);

     if (GetIsPC(oPC))
      GiveXPToCreature(oPC,nXP);
    }
  }

  if (GetHasFeat(FEAT_WEAPON_FOCUS_DWAXE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_DWAXE,oPC))
   {
    if (iWeapon==BASE_ITEM_DWARVENWARAXE)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
      CreateItemOnObject("orcaxed005",oChest);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }
   }

 if (GetHasFeat(FEAT_WEAPON_FOCUS_BATTLE_AXE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_BATTLE_AXE,oPC))
   {
    if (iWeapon==BASE_ITEM_BATTLEAXE)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
      CreateItemOnObject("orcaxeb005",oChest);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }
   }

 if (GetHasFeat(FEAT_WEAPON_FOCUS_HAND_AXE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_HAND_AXE,oPC))
   {
    if (iWeapon==BASE_ITEM_HANDAXE)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
      CreateItemOnObject("orcaxeh005",oChest);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }
   }
}
