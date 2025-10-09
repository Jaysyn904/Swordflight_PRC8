void main()
{
 object oPC=GetLastAttacker();
 object oWeapon=GetLastWeaponUsed(oPC);
 int iWeapon=GetBaseItemType(oWeapon);
 effect eUnlock=EffectVisualEffect(VFX_IMP_KNOCK);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nXP=175;
 object oChest=GetObjectByTag("pl_orcweapon006");

 if (nDone==TRUE)
  return;

 if (GetHasFeat(FEAT_WEAPON_FOCUS_SCYTHE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SCYTHE,oPC))
   {
    if (iWeapon==BASE_ITEM_SCYTHE)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
      CreateItemOnObject("orcscythe005",oChest);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }
   }

 if (GetHasFeat(FEAT_WEAPON_FOCUS_HALBERD,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_HALBERD,oPC))
  {
   if (iWeapon==BASE_ITEM_HALBERD)
    {
     SetLocked(OBJECT_SELF,FALSE);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
     SendMessageToPC(oPC,"The door unlocks.");
     SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
     CreateItemOnObject("orchalberd005",oChest);

     if (GetIsPC(oPC))
      GiveXPToCreature(oPC,nXP);
    }
  }

  if (GetHasFeat(FEAT_WEAPON_FOCUS_SPEAR,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SPEAR,oPC))
   {
    if (iWeapon==BASE_ITEM_SHORTSPEAR)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
      CreateItemOnObject("orcspear005",oChest);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }
   }

 if (GetHasFeat(FEAT_WEAPON_FOCUS_TRIDENT,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_TRIDENT,oPC))
   {
    if (iWeapon==BASE_ITEM_TRIDENT)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
      CreateItemOnObject("orctrident005",oChest);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }
   }
}
