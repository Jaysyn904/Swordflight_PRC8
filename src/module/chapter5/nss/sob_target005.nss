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

 if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_GREAT_AXE,oPC) && iWeapon==BASE_ITEM_GREATAXE)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_DOUBLE_AXE,oPC) && iWeapon==BASE_ITEM_DOUBLEAXE)
    {
     SetLocked(OBJECT_SELF,FALSE);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
     SendMessageToPC(oPC,"The door unlocks.");
     SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

     if (GetIsPC(oPC))
      GiveXPToCreature(oPC,nXP);
    }

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_DWAXE,oPC) && iWeapon==BASE_ITEM_DWARVENWARAXE)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_BATTLE_AXE,oPC) && iWeapon==BASE_ITEM_BATTLEAXE)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_HAND_AXE,oPC) && iWeapon==BASE_ITEM_HANDAXE)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }
}
