//Randomly supply and equip different types of ranged weapons
//Suitable for small creatures
const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;
/*For reference:
NW_WAMMBO005: Fire Bolts
NW_WAMMBO001: Bolts of Frostbite
NW_WAMMBO002: Lightning Bolts
acidbolt001: Acid Bolt
NW_WBWSH001: Shortbow
NW_WBWXL001: Light Crossbow
NW_WBWSL001: Sling
NW_WAMMAR002: Fire Arrows
NW_WAMMAR005: Ice Arrows
NW_WAMMAR006: Lightning Arrows
NW_WAMMAR003: Acid Arrow
NW_WAMMBU007: Lightning Bullets
NW_WAMMBU006: Ice Bullets
NW_WAMMBU005: Fire Bullets
NW_WAMMBU003: Farel's Gold (Bullet)
*/

void main()
{
 int nUser = GetUserDefinedEventNumber();
 object oPC=GetFirstPC();
 object oItemA;
 object oItemB;
 int nRnd=Random(7)+1;
 int nStack=Random(33)+11;
 int nType=Random(4)+1;
 int nLevel=GetHitDice(OBJECT_SELF);
 string sAmmoA;
 string sAmmoB;
 string sAmmoC;

 if (GetHasFeat(FEAT_POINT_BLANK_SHOT,oPC) || GetHasFeat(FEAT_ZEN_ARCHERY,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_SHORTBOW,oPC)
     || GetHasFeat(FEAT_WEAPON_FOCUS_LONGBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SHORTBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LONGBOW,oPC)
     || GetHasFeat(FEAT_RAPID_SHOT,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_LIGHT_CROSSBOW,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_HEAVY_CROSSBOW,oPC)
     || GetHasFeat(FEAT_IMPROVED_CRITICAL_LIGHT_CROSSBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_HEAVY_CROSSBOW,oPC)
     || GetHasFeat(FEAT_RAPID_RELOAD,oPC)|| GetHasFeat(FEAT_WEAPON_FOCUS_SLING,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SLING,oPC))
   {
    nStack=(nStack*2)+10;
   }

 switch (nType)
  {
   case 1:   //Fire ammo
   sAmmoA="nw_wammbo005";
   sAmmoB="nw_wammar002";
   sAmmoC="nw_wammbu005";
   break;

   case 2:   //Ice ammo
   sAmmoA="nw_wammbo001";
   sAmmoB="nw_wammar005";
   sAmmoC="nw_wammbu006";
   break;

   case 3:   //Lightning ammo
   sAmmoA="nw_wammbo002";
   sAmmoB="nw_wammar006";
   sAmmoC="nw_wammbu007";
   break;

   case 4:   //Acid ammo
   sAmmoA="acidbolt001";
   sAmmoB="nw_wammar003";
   sAmmoC="nw_wammbu003";
   break;
  }

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
  {
   if (nRnd < 3)
    {
     oItemA=CreateItemOnObject("nw_wbwxl001",OBJECT_SELF); //Light Crossbow
     ActionEquipItem(oItemA,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oItemA,FALSE);

     if (nLevel > 15)
      {
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(3),oItemA);
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyMaxRangeStrengthMod(3),oItemA);
      }

     else if (nLevel > 10)
      {
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(2),oItemA);
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyMaxRangeStrengthMod(2),oItemA);
      }

     else if (nLevel > 6)
      {
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(1),oItemA);
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyMaxRangeStrengthMod(1),oItemA);
      }

     if (nType==1)
      AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyUnlimitedAmmo(IP_CONST_UNLIMITEDAMMO_1D6FIRE),oItemA);

     else if (nType==2)
      AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyUnlimitedAmmo(IP_CONST_UNLIMITEDAMMO_1D6COLD),oItemA);

     else if (nType==3)
      AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyUnlimitedAmmo(IP_CONST_UNLIMITEDAMMO_1D6LIGHT),oItemA);

     oItemB=CreateItemOnObject(sAmmoA,OBJECT_SELF,nStack);
     SetIdentified(oItemB,FALSE);
    }

   else if (nRnd > 5)
    {
     oItemA=CreateItemOnObject("nw_wbwsl001",OBJECT_SELF); //Sling
     ActionEquipItem(oItemA,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oItemA,FALSE);

     if (nLevel > 15)
      {
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(3),oItemA);
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyMaxRangeStrengthMod(3),oItemA);
      }

     else if (nLevel > 10)
      {
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(2),oItemA);
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyMaxRangeStrengthMod(2),oItemA);
      }

     else if (nLevel > 6)
      {
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(1),oItemA);
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyMaxRangeStrengthMod(1),oItemA);
      }

     if (nType==1)
      AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyUnlimitedAmmo(IP_CONST_UNLIMITEDAMMO_1D6FIRE),oItemA);

     else if (nType==2)
      AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyUnlimitedAmmo(IP_CONST_UNLIMITEDAMMO_1D6COLD),oItemA);

     else if (nType==3)
      AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyUnlimitedAmmo(IP_CONST_UNLIMITEDAMMO_1D6LIGHT),oItemA);

     oItemB=CreateItemOnObject(sAmmoC,OBJECT_SELF,nStack);
     SetIdentified(oItemB,FALSE);
    }

   else
    {
     oItemA=CreateItemOnObject("nw_wbwsh001",OBJECT_SELF); //Shortbow
     ActionEquipItem(oItemA,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oItemA,FALSE);

     if (nLevel > 15)
      {
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(3),oItemA);
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyMaxRangeStrengthMod(3),oItemA);
      }

     else if (nLevel > 10)
      {
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(2),oItemA);
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyMaxRangeStrengthMod(2),oItemA);
      }

     else if (nLevel > 6)
      {
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(1),oItemA);
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyMaxRangeStrengthMod(1),oItemA);
      }

     if (nType==1)
      AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyUnlimitedAmmo(IP_CONST_UNLIMITEDAMMO_1D6FIRE),oItemA);

     else if (nType==2)
      AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyUnlimitedAmmo(IP_CONST_UNLIMITEDAMMO_1D6COLD),oItemA);

     else if (nType==3)
      AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyUnlimitedAmmo(IP_CONST_UNLIMITEDAMMO_1D6LIGHT),oItemA);

     oItemB=CreateItemOnObject(sAmmoB,OBJECT_SELF,nStack);
     SetIdentified(oItemB,FALSE);
    }
  }
}
