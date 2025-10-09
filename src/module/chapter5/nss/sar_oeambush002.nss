void main()
{
 object oPC=GetEnteringObject();
 object oArea=GetObjectByTag("ar_sharpwood002");//OBJECT_SELF;
 int nWeather=GetWeather(oArea);
 object oAmmo;
 object oWeaponA;
 object oWeaponB;
 int nStack=Random(11)+11;
 int nAlign=GetAlignmentGoodEvil(oPC);
 object oArcher=GetObjectByTag("ahunter204");
 object oDruid=GetObjectByTag("ahunter205");
 object oRanger=GetObjectByTag("ahunter208");
 object oShield=GetItemPossessedBy(oDruid,"NW_ASHLW001");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (!GetIsPC(oPC))
  return;

 if (nWeather==WEATHER_RAIN)
  {
   SetWeather(OBJECT_SELF,WEATHER_RAIN);
   SetSkyBox(SKYBOX_GRASS_STORM,OBJECT_SELF);
  }

 else
  {
   SetWeather(OBJECT_SELF,WEATHER_CLEAR);
   SetSkyBox(SKYBOX_GRASS_CLEAR,OBJECT_SELF);
  }

 if (GetHasFeat(FEAT_POINT_BLANK_SHOT,oPC) || GetHasFeat(FEAT_ZEN_ARCHERY,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_SHORTBOW,oPC)
     || GetHasFeat(FEAT_WEAPON_FOCUS_LONGBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SHORTBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LONGBOW,oPC)
     || GetHasFeat(FEAT_RAPID_SHOT,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_LIGHT_CROSSBOW,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_HEAVY_CROSSBOW,oPC)
     || GetHasFeat(FEAT_IMPROVED_CRITICAL_LIGHT_CROSSBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_HEAVY_CROSSBOW,oPC)
     || GetHasFeat(FEAT_RAPID_RELOAD,oPC)|| GetHasFeat(FEAT_WEAPON_FOCUS_SLING,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SLING,oPC))
   {
    nStack=(nStack*3)+15;
   }

 if (nDone==FALSE)
  {
   if (GetHasFeat(FEAT_WEAPON_FOCUS_LONGBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LONGBOW,oPC))
      {
       oWeaponA=CreateItemOnObject("elfbowl005",oArcher);
       DelayCommand(0.5,AssignCommand(oArcher,ActionEquipItem(oWeaponA,INVENTORY_SLOT_RIGHTHAND)));
      }

     else
      {
       oWeaponA=CreateItemOnObject("elfbows005",oArcher);
       DelayCommand(0.5,AssignCommand(oArcher,ActionEquipItem(oWeaponA,INVENTORY_SLOT_RIGHTHAND)));
      }

     oAmmo=CreateItemOnObject("stormarrow001",oArcher,nStack);
     SetIdentified(oAmmo,FALSE);

     AssignCommand(oArcher,ActionCastSpellAtObject(SPELL_MAGE_ARMOR,oArcher,METAMAGIC_ANY,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE));

     if (nAlign==ALIGNMENT_EVIL)
      AssignCommand(oArcher,ActionCastSpellAtObject(SPELL_PROTECTION_FROM_EVIL,oArcher,METAMAGIC_ANY,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE));

     else
      AssignCommand(oArcher,ActionCastSpellAtObject(SPELL_PROTECTION_FROM_GOOD,oArcher,METAMAGIC_ANY,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE));

   if (GetHasFeat(FEAT_WEAPON_FOCUS_CLUB,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_CLUB,oPC) ||
         GetHasFeat(FEAT_GOOD_AIM,oPC) || GetHasFeat(FEAT_BATTLE_TRAINING_VERSUS_REPTILIANS,oPC))
      {
       oWeaponB=CreateItemOnObject("chultclub005",oDruid);
       DelayCommand(0.5,AssignCommand(oDruid,ActionEquipItem(oWeaponB,INVENTORY_SLOT_RIGHTHAND)));
       DelayCommand(0.5,AssignCommand(oDruid,ActionEquipItem(oShield,INVENTORY_SLOT_LEFTHAND)));
      }

     else
      {
       oWeaponB=CreateItemOnObject("chultstaff005",oDruid);
       DelayCommand(0.5,AssignCommand(oDruid,ActionEquipItem(oWeaponB,INVENTORY_SLOT_RIGHTHAND)));
      }

    if (GetHasFeat(FEAT_WEAPON_FOCUS_THROWING_AXE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_THROWING_AXE,oPC))
     {
      CreateItemOnObject("blkravenaxe005",oRanger);
     }

    if (GetHasFeat(FEAT_WEAPON_FOCUS_DART,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_DART,oPC))
     {
      CreateItemOnObject("icedart005",oRanger);
     }

    if (GetHasFeat(FEAT_WEAPON_FOCUS_SHURIKEN,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SHURIKEN,oPC))
     {
      CreateItemOnObject("flamestar005",oRanger);
     }

    SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

}
