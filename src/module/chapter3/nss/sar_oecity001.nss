#include "prc_inc_racial"

void main()
{
 object oPC=GetEnteringObject();
 object oArea=OBJECT_SELF;
 object oReference=GetObjectByTag("wp_valkpt004");
 int nDone=GetLocalInt(OBJECT_SELF,"SPAWNDONE");
 location lSpawnA=GetLocation(GetObjectByTag("wp_cmnrspwn101"));
 location lSpawnB=GetLocation(GetObjectByTag("wp_cmnrspwn102"));
 location lSpawnC=GetLocation(GetObjectByTag("wp_cmnrspwn103"));
 location lSpawnD=GetLocation(GetObjectByTag("wp_cmnrspwn104"));
 location lSpawnE=GetLocation(GetObjectByTag("wp_cmnrspwn105"));
 location lSpawnF=GetLocation(GetObjectByTag("wp_cmnrspwn106"));
 object oCommoner=GetNearestObjectByTag("commoner003",oReference,1);
 int nRemoveA;
 int nRemoveB=1;
 int nRace=MyPRCGetRacialType(oPC);
 int nRnd=d2();
 object oAch=GetObjectByTag("achillan001");
 location lWeaponA=GetLocation(GetObjectByTag("wp_achillan001"));
 location lWeaponB=GetLocation(GetObjectByTag("wp_achillan002"));
 int nWDone=GetLocalInt(OBJECT_SELF,"WEAPONDONE");

 if (!GetIsPC(oPC))
  return;

 if (GetWeather(oArea)==WEATHER_RAIN && GetSkyBox(oArea)==SKYBOX_GRASS_CLEAR)
  {
   SetSkyBox(SKYBOX_GRASS_STORM,oArea);
  }

 else if (GetSkyBox(oArea) != SKYBOX_GRASS_CLEAR)
  {
   SetSkyBox(SKYBOX_GRASS_CLEAR,oArea);
  }

 if (!GetIsNight() && nDone==FALSE)
  {
   CreateObject(OBJECT_TYPE_CREATURE,"commoner003",lSpawnA);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner003",lSpawnB);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner003",lSpawnC);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner003",lSpawnD);
   CreateObject(OBJECT_TYPE_CREATURE,"commoner003",lSpawnE);
   CreateObject(OBJECT_TYPE_CREATURE,"sailor001",lSpawnF);

   SetLocalInt(OBJECT_SELF,"SPAWNDONE",TRUE);
  }

 if (GetIsNight() && nDone==TRUE)
  {
   for (nRemoveA=1; nRemoveA <=6; nRemoveA++)
    {
     DestroyObject(oCommoner);
     nRemoveB++;
     oCommoner=GetNearestObjectByTag("commoner003",oReference,nRemoveB);
    }

   SetLocalInt(OBJECT_SELF,"SPAWNDONE",FALSE);
  }

 if (nWDone==FALSE)
  {
   //Give Achillan a melee weapon tailored to PC's feats
 if (GetHasFeat(FEAT_WEAPON_FOCUS_GREAT_SWORD,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_GREAT_SWORD,oPC))
  {
   CreateItemOnObject("frostswordg004",oAch);
   CreateObject(OBJECT_TYPE_ITEM,"frostswordg004",lWeaponA);
   CreateObject(OBJECT_TYPE_ITEM,"frostswordg004",lWeaponB);
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_GREAT_AXE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_GREAT_AXE,oPC))
  {
   CreateItemOnObject("frostaxeh004",oAch);
   CreateObject(OBJECT_TYPE_ITEM,"frostaxeh004",lWeaponA);
   CreateObject(OBJECT_TYPE_ITEM,"frostaxeh004",lWeaponB);
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_HEAVY_FLAIL,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_HEAVY_FLAIL,oPC))
  {
   CreateItemOnObject("frostflailh004",oAch);
   CreateObject(OBJECT_TYPE_ITEM,"frostflailh004",lWeaponA);
   CreateObject(OBJECT_TYPE_ITEM,"frostflailh004",lWeaponB);
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_HALBERD,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_HALBERD,oPC))
  {
   CreateItemOnObject("frosthalberd004",oAch);
   CreateObject(OBJECT_TYPE_ITEM,"frosthalberd004",lWeaponA);
   CreateObject(OBJECT_TYPE_ITEM,"frosthalberd004",lWeaponB);
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_SCYTHE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SCYTHE,oPC))
  {
   CreateItemOnObject("frostscythe004",oAch);
   CreateObject(OBJECT_TYPE_ITEM,"frostscythe004",lWeaponA);
   CreateObject(OBJECT_TYPE_ITEM,"frostscythe004",lWeaponB);
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_BASTARD_SWORD,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_BASTARD_SWORD,oPC))
  {
   CreateItemOnObject("frostswordb004",oAch);
   CreateObject(OBJECT_TYPE_ITEM,"frostswordb004",lWeaponA);
   CreateObject(OBJECT_TYPE_ITEM,"frostswordb004",lWeaponB);
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_KATANA,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_KATANA,oPC))
  {
   CreateItemOnObject("frostkatana004",oAch);
   CreateObject(OBJECT_TYPE_ITEM,"frostkatana004",lWeaponA);
   CreateObject(OBJECT_TYPE_ITEM,"frostkatana004",lWeaponB);
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_DWAXE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_DWAXE,oPC))
  {
   CreateItemOnObject("frostaxed004",oAch);
   CreateObject(OBJECT_TYPE_ITEM,"frostaxed004",lWeaponA);
   CreateObject(OBJECT_TYPE_ITEM,"frostaxed004",lWeaponB);
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_TWO_BLADED_SWORD,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_TWO_BLADED_SWORD,oPC))
  {
   CreateItemOnObject("frostswordtb004",oAch);
   CreateObject(OBJECT_TYPE_ITEM,"frostswordtb004",lWeaponA);
   CreateObject(OBJECT_TYPE_ITEM,"frostswordtb004",lWeaponB);
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_DOUBLE_AXE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_DOUBLE_AXE,oPC))
  {
   CreateItemOnObject("frostaxedbl004",oAch);
   CreateObject(OBJECT_TYPE_ITEM,"frostaxedbl004",lWeaponA);
   CreateObject(OBJECT_TYPE_ITEM,"frostaxedbl004",lWeaponB);
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_DIRE_MACE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_DIRE_MACE,oPC))
  {
   CreateItemOnObject("frostmaced004",oAch);
   CreateObject(OBJECT_TYPE_ITEM,"frostmaced004",lWeaponA);
   CreateObject(OBJECT_TYPE_ITEM,"frostmaced004",lWeaponB);
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_WAR_HAMMER,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_WAR_HAMMER,oPC))
  {
   CreateItemOnObject("frosthamr004",oAch);
   CreateObject(OBJECT_TYPE_ITEM,"frosthamr004",lWeaponA);
   CreateObject(OBJECT_TYPE_ITEM,"frosthamr004",lWeaponB);
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_BATTLE_AXE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_BATTLE_AXE,oPC))
  {
   CreateItemOnObject("frostaxe004",oAch);
   CreateObject(OBJECT_TYPE_ITEM,"frostaxe004",lWeaponA);
   CreateObject(OBJECT_TYPE_ITEM,"frostaxe004",lWeaponB);
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_LIGHT_FLAIL,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LIGHT_FLAIL,oPC))
  {
   CreateItemOnObject("frostflail004",oAch);
   CreateObject(OBJECT_TYPE_ITEM,"frostflail004",lWeaponA);
   CreateObject(OBJECT_TYPE_ITEM,"frostflail004",lWeaponB);
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_MORNING_STAR,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_MORNING_STAR,oPC))
  {
   CreateItemOnObject("froststar004",oAch);
   CreateObject(OBJECT_TYPE_ITEM,"froststar004",lWeaponA);
   CreateObject(OBJECT_TYPE_ITEM,"froststar004",lWeaponB);
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_LONG_SWORD,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LONG_SWORD,oPC))
  {
   CreateItemOnObject("frostsword004",oAch);
   CreateObject(OBJECT_TYPE_ITEM,"frostsword004",lWeaponA);
   CreateObject(OBJECT_TYPE_ITEM,"frostsword004",lWeaponB);
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_SPEAR,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SPEAR,oPC))
  {
   CreateItemOnObject("frostspear004",oAch);
   CreateObject(OBJECT_TYPE_ITEM,"frostspear004",lWeaponA);
   CreateObject(OBJECT_TYPE_ITEM,"frostspear004",lWeaponB);
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_SCIMITAR,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SCIMITAR,oPC))
  {
   CreateItemOnObject("frostscim004",oAch);
   CreateObject(OBJECT_TYPE_ITEM,"frostscim004",lWeaponA);
   CreateObject(OBJECT_TYPE_ITEM,"frostscim004",lWeaponB);
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_RAPIER,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_RAPIER,oPC))
  {
   CreateItemOnObject("frostrapier004",oAch);
   CreateObject(OBJECT_TYPE_ITEM,"frostrapier004",lWeaponA);
   CreateObject(OBJECT_TYPE_ITEM,"frostrapier004",lWeaponB);
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_SHORT_SWORD,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SHORT_SWORD,oPC))
  {
   CreateItemOnObject("frostswords004",oAch);
   CreateObject(OBJECT_TYPE_ITEM,"frostswords004",lWeaponA);
   CreateObject(OBJECT_TYPE_ITEM,"frostswords004",lWeaponB);
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_LIGHT_MACE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LIGHT_MACE,oPC))
  {
   CreateItemOnObject("frostmace004",oAch);
   CreateObject(OBJECT_TYPE_ITEM,"frostmace004",lWeaponA);
   CreateObject(OBJECT_TYPE_ITEM,"frostmace004",lWeaponB);
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_HAND_AXE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_HAND_AXE,oPC))
  {
   CreateItemOnObject("frostaxel004",oAch);
   CreateObject(OBJECT_TYPE_ITEM,"frostaxel004",lWeaponA);
   CreateObject(OBJECT_TYPE_ITEM,"frostaxel004",lWeaponB);
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_KAMA,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_KAMA,oPC))
  {
   CreateItemOnObject("frostkama004",oAch);
   CreateObject(OBJECT_TYPE_ITEM,"frostkama004",lWeaponA);
   CreateObject(OBJECT_TYPE_ITEM,"frostkama004",lWeaponB);
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_CLUB,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_CLUB,oPC))
  {
   CreateItemOnObject("frostclub004",oAch);
   CreateObject(OBJECT_TYPE_ITEM,"frostclub004",lWeaponA);
   CreateObject(OBJECT_TYPE_ITEM,"frostclub004",lWeaponB);
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_SICKLE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SICKLE,oPC))
  {
   CreateItemOnObject("frostsickle004",oAch);
   CreateObject(OBJECT_TYPE_ITEM,"frostsickle004",lWeaponA);
   CreateObject(OBJECT_TYPE_ITEM,"frostsickle004",lWeaponB);
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_STAFF,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_STAFF,oPC))
  {
   CreateItemOnObject("froststaff004",oAch);
   CreateObject(OBJECT_TYPE_ITEM,"froststaff004",lWeaponA);
   CreateObject(OBJECT_TYPE_ITEM,"froststaff004",lWeaponB);
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_KUKRI,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_KUKRI,oPC))
  {
   CreateItemOnObject("frostkukri004",oAch);
   CreateObject(OBJECT_TYPE_ITEM,"frostkukri004",lWeaponA);
   CreateObject(OBJECT_TYPE_ITEM,"frostkukri004",lWeaponB);
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_LIGHT_HAMMER,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LIGHT_HAMMER,oPC))
  {
   CreateItemOnObject("frosthamrl004",oAch);
   CreateObject(OBJECT_TYPE_ITEM,"frosthamrl004",lWeaponA);
   CreateObject(OBJECT_TYPE_ITEM,"frosthamrl004",lWeaponB);
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_DAGGER,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_DAGGER,oPC))
  {
   CreateItemOnObject("frostdagger004",oAch);
   CreateObject(OBJECT_TYPE_ITEM,"frostdagger004",lWeaponA);
   CreateObject(OBJECT_TYPE_ITEM,"frostdagger004",lWeaponB);
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_WHIP,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_WHIP,oPC))
  {
   CreateItemOnObject("frostwhip004",oAch);
   CreateObject(OBJECT_TYPE_ITEM,"frostwhip004",lWeaponA);
   CreateObject(OBJECT_TYPE_ITEM,"frostwhip004",lWeaponB);
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_TRIDENT,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_TRIDENT,oPC))
  {
   CreateItemOnObject("frosttrident004",oAch);
   CreateObject(OBJECT_TYPE_ITEM,"frosttrident004",lWeaponA);
   CreateObject(OBJECT_TYPE_ITEM,"frosttrident004",lWeaponB);
  }

 else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_MONK,oPC))
  {
   CreateItemOnObject("frostkama004",oAch);
   CreateObject(OBJECT_TYPE_ITEM,"frostkama004",lWeaponA);
   CreateObject(OBJECT_TYPE_ITEM,"frostkama004",lWeaponB);
  }

 else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_EXOTIC,oPC))
  {
   if (GetHasFeat(FEAT_WEAPON_FINESSE,oPC))
    {
     CreateItemOnObject("frostkukri004",oAch);
     CreateObject(OBJECT_TYPE_ITEM,"frostkukri004",lWeaponA);
     CreateObject(OBJECT_TYPE_ITEM,"frostkukri004",lWeaponB);
    }

   else if (nRnd > 1)
     {
      CreateItemOnObject("frostswordb004",oAch);
      CreateObject(OBJECT_TYPE_ITEM,"frostswordb004",lWeaponA);
      CreateObject(OBJECT_TYPE_ITEM,"frostswordb004",lWeaponB);
     }

   else
    {
     CreateItemOnObject("frostkatana004",oAch);
     CreateObject(OBJECT_TYPE_ITEM,"frostkatana004",lWeaponA);
     CreateObject(OBJECT_TYPE_ITEM,"frostkatana004",lWeaponB);
    }
   }

  else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_MARTIAL,oPC))
   {
    if (GetHasFeat(FEAT_WEAPON_FINESSE,oPC) || nRace==RACIAL_TYPE_HALFLING || nRace==RACIAL_TYPE_GNOME)
     {
      CreateItemOnObject("frostswords004",oAch);
      CreateObject(OBJECT_TYPE_ITEM,"frostswords004",lWeaponA);
      CreateObject(OBJECT_TYPE_ITEM,"frostswords004",lWeaponB);
     }

    else if (nRnd > 1)
     {
      CreateItemOnObject("frosthamr004",oAch);
      CreateObject(OBJECT_TYPE_ITEM,"frosthamr004",lWeaponA);
      CreateObject(OBJECT_TYPE_ITEM,"frosthamr004",lWeaponB);
     }

    else
     {
      CreateItemOnObject("frostaxe004",oAch);
      CreateObject(OBJECT_TYPE_ITEM,"frostaxe004",lWeaponA);
      CreateObject(OBJECT_TYPE_ITEM,"frostaxe004",lWeaponB);
     }
   }

  else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_ELF,oPC))
   {
    if (GetHasFeat(FEAT_WEAPON_FINESSE,oPC))
     {
      CreateItemOnObject("frostrapier004",oAch);
      CreateObject(OBJECT_TYPE_ITEM,"frostrapier004",lWeaponA);
      CreateObject(OBJECT_TYPE_ITEM,"frostrapier004",lWeaponB);
     }

    else
     {
      CreateItemOnObject("frostsword004",oAch);
      CreateObject(OBJECT_TYPE_ITEM,"frostsword004",lWeaponA);
      CreateObject(OBJECT_TYPE_ITEM,"frostsword004",lWeaponB);
     }
   }

  else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_DRUID,oPC))
   {
    CreateItemOnObject("frostsickle004",oAch);
    CreateObject(OBJECT_TYPE_ITEM,"frostsickle004",lWeaponA);
    CreateObject(OBJECT_TYPE_ITEM,"frostsickle004",lWeaponB);
   }

  else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_ROGUE,oPC))
   {
    if (nRnd > 1)
     {
      CreateItemOnObject("frostmace004",oAch);
      CreateObject(OBJECT_TYPE_ITEM,"frostmace004",lWeaponA);
      CreateObject(OBJECT_TYPE_ITEM,"frostmace004",lWeaponB);
     }

    else
     {
      CreateItemOnObject("frostswords004",oAch);
      CreateObject(OBJECT_TYPE_ITEM,"frostswords004",lWeaponA);
      CreateObject(OBJECT_TYPE_ITEM,"frostswords004",lWeaponB);
     }
   }

  else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_SIMPLE,oPC))
   {
    if (GetHasFeat(FEAT_WEAPON_FINESSE,oPC) || nRace==RACIAL_TYPE_HALFLING || nRace==RACIAL_TYPE_GNOME)
     {
      CreateItemOnObject("frostmace004",oAch);
      CreateObject(OBJECT_TYPE_ITEM,"frostmace004",lWeaponA);
      CreateObject(OBJECT_TYPE_ITEM,"frostmace004",lWeaponB);
     }

    else
     {
      CreateItemOnObject("froststar004",oAch);
      CreateObject(OBJECT_TYPE_ITEM,"froststar004",lWeaponA);
      CreateObject(OBJECT_TYPE_ITEM,"froststar004",lWeaponB);
     }
   }

  else
   {
    CreateItemOnObject("frostdagger004",oAch);
    CreateObject(OBJECT_TYPE_ITEM,"frostdagger004",lWeaponA);
    CreateObject(OBJECT_TYPE_ITEM,"frostdagger004",lWeaponB);
   }

   SetLocalInt(OBJECT_SELF,"WEAPONDONE",TRUE);
  }
}
