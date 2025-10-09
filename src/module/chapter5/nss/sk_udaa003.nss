const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
 {
   int nUser = GetUserDefinedEventNumber();
   object oPC=GetFirstPC();
   object oAmmo;
   object oWeapon;
   int nStack=Random(11)+11;
   int nAlign=GetAlignmentGoodEvil(oPC);

   if (GetHasFeat(FEAT_POINT_BLANK_SHOT,oPC) || GetHasFeat(FEAT_ZEN_ARCHERY,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_SHORTBOW,oPC)
     || GetHasFeat(FEAT_WEAPON_FOCUS_LONGBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SHORTBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LONGBOW,oPC)
     || GetHasFeat(FEAT_RAPID_SHOT,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_LIGHT_CROSSBOW,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_HEAVY_CROSSBOW,oPC)
     || GetHasFeat(FEAT_IMPROVED_CRITICAL_LIGHT_CROSSBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_HEAVY_CROSSBOW,oPC)
     || GetHasFeat(FEAT_RAPID_RELOAD,oPC)|| GetHasFeat(FEAT_WEAPON_FOCUS_SLING,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SLING,oPC))
   {
    nStack=(nStack*3)+15;
   }

   if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
    {
     if (GetHasFeat(FEAT_WEAPON_FOCUS_HEAVY_CROSSBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_HEAVY_CROSSBOW,oPC))
      {
       oWeapon=CreateItemOnObject("gnomexbowh005",OBJECT_SELF);
       DelayCommand(0.5,ActionEquipItem(oWeapon,INVENTORY_SLOT_RIGHTHAND));
      }

     else
      {
       oWeapon=CreateItemOnObject("gnomexbowl005",OBJECT_SELF);
       DelayCommand(0.5,ActionEquipItem(oWeapon,INVENTORY_SLOT_RIGHTHAND));
      }

     oAmmo=CreateItemOnObject("burnbolt001",OBJECT_SELF,nStack);
     SetIdentified(oAmmo,FALSE);

     ActionCastSpellAtObject(SPELL_MAGE_ARMOR,OBJECT_SELF,METAMAGIC_ANY,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);

     if (nAlign==ALIGNMENT_EVIL)
      ActionCastSpellAtObject(SPELL_PROTECTION_FROM_EVIL,OBJECT_SELF,METAMAGIC_ANY,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);

     else
      ActionCastSpellAtObject(SPELL_PROTECTION_FROM_GOOD,OBJECT_SELF,METAMAGIC_ANY,FALSE,0,PROJECTILE_PATH_TYPE_DEFAULT,TRUE);
    }
}
