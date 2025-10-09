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

 if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_WHIP,oPC) && iWeapon==BASE_ITEM_WHIP)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_KUKRI,oPC) && iWeapon==BASE_ITEM_KUKRI)
    {
     SetLocked(OBJECT_SELF,FALSE);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
     SendMessageToPC(oPC,"The door unlocks.");
     SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

     if (GetIsPC(oPC))
      GiveXPToCreature(oPC,nXP);
    }

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_KAMA,oPC) && iWeapon==BASE_ITEM_KAMA)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_SICKLE,oPC) && iWeapon==BASE_ITEM_SICKLE)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }

 else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_DAGGER,oPC) && iWeapon==BASE_ITEM_DAGGER)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }
}
