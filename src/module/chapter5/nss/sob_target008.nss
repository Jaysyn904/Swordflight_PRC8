void main()
{
 object oPC=GetLastAttacker();
 object oWeapon=GetLastWeaponUsed(oPC);
 int iWeapon=GetBaseItemType(oWeapon);
 effect eUnlock=EffectVisualEffect(VFX_IMP_KNOCK);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nXP=175;
 object oChest=GetObjectByTag("pl_orcweapon004");

 if (nDone==TRUE)
  return;

 if (GetHasFeat(FEAT_WEAPON_FOCUS_GREAT_SWORD,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_GREAT_SWORD,oPC))
   {
    if (iWeapon==BASE_ITEM_GREATSWORD)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
      CreateItemOnObject("orcfalc005",oChest);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }
   }

 if (GetHasFeat(FEAT_WEAPON_FOCUS_TWO_BLADED_SWORD,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_TWO_BLADED_SWORD,oPC))
  {
   if (iWeapon==BASE_ITEM_TWOBLADEDSWORD)
    {
     SetLocked(OBJECT_SELF,FALSE);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
     SendMessageToPC(oPC,"The door unlocks.");
     SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
     CreateItemOnObject("orcdualswrd005",oChest);

     if (GetIsPC(oPC))
      GiveXPToCreature(oPC,nXP);
    }
  }

  if (GetHasFeat(FEAT_WEAPON_FOCUS_BASTARD_SWORD,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_BASTARD_SWORD,oPC))
   {
    if (iWeapon==BASE_ITEM_BASTARDSWORD)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
      CreateItemOnObject("orcbstswrd005",oChest);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }
   }

 if (GetHasFeat(FEAT_WEAPON_FOCUS_KATANA,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_KATANA,oPC))
   {
    if (iWeapon==BASE_ITEM_KATANA)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
      CreateItemOnObject("orckat005",oChest);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }
   }

 if (GetHasFeat(FEAT_WEAPON_FOCUS_SCIMITAR,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SCIMITAR,oPC))
   {
    if (iWeapon==BASE_ITEM_SCIMITAR)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
      CreateItemOnObject("orcscim005",oChest);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }
   }

 if (GetHasFeat(FEAT_WEAPON_FOCUS_RAPIER,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_RAPIER,oPC))
   {
    if (iWeapon==BASE_ITEM_RAPIER)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
      CreateItemOnObject("orcrpr005",oChest);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }
   }

 if (GetHasFeat(FEAT_WEAPON_FOCUS_LONG_SWORD,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LONG_SWORD,oPC))
   {
    if (iWeapon==BASE_ITEM_LONGSWORD)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
      CreateItemOnObject("orclswrd005",oChest);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }
   }

 if (GetHasFeat(FEAT_WEAPON_FOCUS_SHORT_SWORD,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SHORT_SWORD,oPC))
   {
    if (iWeapon==BASE_ITEM_SHORTSWORD)
     {
      SetLocked(OBJECT_SELF,FALSE);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,OBJECT_SELF);
      SendMessageToPC(oPC,"The door unlocks.");
      SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
      CreateItemOnObject("orcsswrd005",oChest);

      if (GetIsPC(oPC))
       GiveXPToCreature(oPC,nXP);
     }
   }
}
