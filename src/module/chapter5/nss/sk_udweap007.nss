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
   object oShield=GetItemPossessedBy(OBJECT_SELF,"NW_ASHMLW001");

   if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
    {
     if (GetHasFeat(FEAT_WEAPON_FOCUS_CLUB,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_CLUB,oPC) ||
         GetHasFeat(FEAT_GOOD_AIM,oPC) || GetHasFeat(FEAT_BATTLE_TRAINING_VERSUS_REPTILIANS,oPC))
      {
       oWeapon=CreateItemOnObject("chultclub005",OBJECT_SELF);
       DelayCommand(0.5,ActionEquipItem(oWeapon,INVENTORY_SLOT_RIGHTHAND));
       DelayCommand(0.5,ActionEquipItem(oShield,INVENTORY_SLOT_LEFTHAND));
      }

     else
      {
       oWeapon=CreateItemOnObject("chultstaff005",OBJECT_SELF);
       DelayCommand(0.5,ActionEquipItem(oWeapon,INVENTORY_SLOT_RIGHTHAND));
      }
    }
}
