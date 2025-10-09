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

 if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_SCYTHE,oPC) && iWeapon==BASE_ITEM_SCYTHE)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_HALBERD,oPC) && iWeapon==BASE_ITEM_HALBERD)
    {
     SetLocked(OBJECT_SELF,FALSE);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
     SendMessageToPC(oPC,"The door unlocks.");
     SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

     if (GetIsPC(oPC))
      GiveXPToCreature(oPC,nXP);
    }

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_SPEAR,oPC) && iWeapon==BASE_ITEM_SHORTSPEAR)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_TRIDENT,oPC) && iWeapon==BASE_ITEM_TRIDENT)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }
}
