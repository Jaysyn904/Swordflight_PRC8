void main()
{
 object oPC=GetEnteringObject();
 object oArea=OBJECT_SELF;
 int nWeather=GetWeather(oArea);
 int nSkybox=GetSkyBox(oArea);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oAmmo;
 object oWeapon;
 int nStack=Random(11)+11;
 object oGnome=GetObjectByTag("ahunter103");

 if (!GetIsPC(oPC))
  return;

 if (nWeather==WEATHER_RAIN && nSkybox==SKYBOX_GRASS_CLEAR)
  {
   SetSkyBox(SKYBOX_GRASS_STORM,oArea);
  }

 else if (nSkybox != SKYBOX_GRASS_CLEAR)
  {
   SetSkyBox(SKYBOX_GRASS_CLEAR,oArea);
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
   if (GetHasFeat(FEAT_WEAPON_FOCUS_HEAVY_CROSSBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_HEAVY_CROSSBOW,oPC))
      {
       oWeapon=CreateItemOnObject("gnomexbowh005",oGnome);
       DelayCommand(0.5,AssignCommand(oGnome,ActionEquipItem(oWeapon,INVENTORY_SLOT_RIGHTHAND)));
      }

     else
      {
       oWeapon=CreateItemOnObject("gnomexbowl005",oGnome);
       DelayCommand(0.5,AssignCommand(oGnome,ActionEquipItem(oWeapon,INVENTORY_SLOT_RIGHTHAND)));
      }

     oAmmo=CreateItemOnObject("burnbolt001",oGnome,nStack);
     SetIdentified(oAmmo,FALSE);

     SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

}
