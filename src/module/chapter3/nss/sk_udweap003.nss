const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser=GetUserDefinedEventNumber();
 object oPC=GetFirstPC();
 int nStack=Random(33)+11;

  if (GetHasFeat(FEAT_POINT_BLANK_SHOT,oPC) || GetHasFeat(FEAT_ZEN_ARCHERY,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_SHORTBOW,oPC)
     || GetHasFeat(FEAT_WEAPON_FOCUS_LONGBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SHORTBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LONGBOW,oPC)
     || GetHasFeat(FEAT_RAPID_SHOT,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_LIGHT_CROSSBOW,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_HEAVY_CROSSBOW,oPC)
     || GetHasFeat(FEAT_IMPROVED_CRITICAL_LIGHT_CROSSBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_HEAVY_CROSSBOW,oPC)
     || GetHasFeat(FEAT_RAPID_RELOAD,oPC)|| GetHasFeat(FEAT_WEAPON_FOCUS_SLING,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SLING,oPC))
   {
    nStack=(nStack*2)+10;
   }

 if (nUser == 100)//EVENT_USER_DEFINED_POSTSPAWN)
  {
   if (GetHasFeat(FEAT_WEAPON_FOCUS_LONGBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LONGBOW,oPC))
    {
     CreateItemOnObject("hrtseekbow001");
     CreateItemOnObject("poisonarrow001",OBJECT_SELF,nStack);
    }

   else if (GetHasFeat(FEAT_WEAPON_FOCUS_SLING,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SLING,oPC))
    {
     CreateItemOnObject("arvrnsling004");
     CreateItemOnObject("pestbullet001",OBJECT_SELF,nStack);
    }

   else if (GetHasFeat(FEAT_WEAPON_FOCUS_HEAVY_CROSSBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_HEAVY_CROSSBOW,oPC)
            || GetHasFeat(FEAT_WEAPON_FOCUS_LIGHT_CROSSBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LIGHT_CROSSBOW,oPC))
    {
     CreateItemOnObject("mstrxbow004");
     CreateItemOnObject("poisonbolt001",OBJECT_SELF,nStack);
    }

   else if (GetHasFeat(FEAT_GOOD_AIM,oPC) || GetHasFeat(FEAT_BATTLE_TRAINING_VERSUS_REPTILIANS,oPC))
    {
     if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_DRUID,oPC) || GetHasFeat(FEAT_WEAPON_PROFICIENCY_ROGUE,oPC)
         || GetHasFeat(FEAT_WEAPON_PROFICIENCY_MONK,oPC) || GetHasFeat(FEAT_WEAPON_PROFICIENCY_SIMPLE,oPC))
       {
        CreateItemOnObject("arvrnsling004");
        CreateItemOnObject("pestbullet001",OBJECT_SELF,nStack);
       }

      else
       {
        CreateItemOnObject("mstrxbow004");
        CreateItemOnObject("poisonbolt001",OBJECT_SELF,nStack);
       }
    }

   else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_MARTIAL,oPC) || GetHasFeat(FEAT_WEAPON_PROFICIENCY_ELF,oPC))
    {
     CreateItemOnObject("hrtseekbow001");
     CreateItemOnObject("poisonarrow001",OBJECT_SELF,nStack);
    }

   else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_DRUID,oPC))
    {
     CreateItemOnObject("arvrnsling004");
     CreateItemOnObject("pestbullet001",OBJECT_SELF,nStack);
    }

   else
    {
     CreateItemOnObject("mstrxbow004");
     CreateItemOnObject("poisonbolt001",OBJECT_SELF,nStack);
    }
  }
}
