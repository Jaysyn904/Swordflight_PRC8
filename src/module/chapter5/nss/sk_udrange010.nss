//Randomly supply and equip different types of ranged weapons, with enhancements scaled to level, and with "Storm" ammunition
const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser = GetUserDefinedEventNumber();
 object oPC=GetFirstPC();
 int nStack=Random(30)+15;
 object oItemA;
 object oItemB;
 int nRndA=Random(7)+1;
 int nRndB=Random(3)+1;
 int nLevel=GetHitDice(OBJECT_SELF);
 int nWpnStr=nLevel/7;
 string sAmmoA="stormarrow001";
 string sAmmoB="stormbolt001";
 string sAmmoC="stormbullet001";
 int nRndC=Random(7)+1;


 if (GetHasFeat(FEAT_POINT_BLANK_SHOT,oPC) || GetHasFeat(FEAT_ZEN_ARCHERY,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_SHORTBOW,oPC)
     || GetHasFeat(FEAT_WEAPON_FOCUS_LONGBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SHORTBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LONGBOW,oPC)
     || GetHasFeat(FEAT_RAPID_SHOT,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_LIGHT_CROSSBOW,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_HEAVY_CROSSBOW,oPC)
     || GetHasFeat(FEAT_IMPROVED_CRITICAL_LIGHT_CROSSBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_HEAVY_CROSSBOW,oPC)
     || GetHasFeat(FEAT_RAPID_RELOAD,oPC)|| GetHasFeat(FEAT_WEAPON_FOCUS_SLING,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SLING,oPC))
   {
    nStack=(nStack+65);
   }

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
  {
   if (nRndB > 1)
    {
     if ( GetHasFeat(FEAT_WEAPON_FOCUS_SHORTBOW,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_LONGBOW,oPC)
        || GetHasFeat(FEAT_IMPROVED_CRITICAL_SHORTBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LONGBOW,oPC))

      {
       oItemA=CreateItemOnObject("nw_wbwln001",OBJECT_SELF); //Longbow
       ActionEquipItem(oItemA,INVENTORY_SLOT_RIGHTHAND);
       SetDroppableFlag(oItemA,FALSE);

       if (nLevel > 5)
        {
         AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(nWpnStr),oItemA);
         AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyMaxRangeStrengthMod(nWpnStr),oItemA);
        }

       oItemB=CreateItemOnObject(sAmmoA,OBJECT_SELF,nStack);
       SetIdentified(oItemB,FALSE);

       if (nRndC > 3)
        SetDroppableFlag(oItemB,FALSE);
      }

     else if (GetHasFeat(FEAT_WEAPON_FOCUS_LIGHT_CROSSBOW,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_HEAVY_CROSSBOW,oPC)
       || GetHasFeat(FEAT_IMPROVED_CRITICAL_LIGHT_CROSSBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_HEAVY_CROSSBOW,oPC)
       || GetHasFeat(FEAT_RAPID_RELOAD,oPC))

      {
       oItemA=CreateItemOnObject("nw_wbwxh001",OBJECT_SELF); //Heavy Crossbow
       ActionEquipItem(oItemA,INVENTORY_SLOT_RIGHTHAND);
       SetDroppableFlag(oItemA,FALSE);

       if (nLevel > 5)
        {
         AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(nWpnStr),oItemA);
         AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyMaxRangeStrengthMod(nWpnStr),oItemA);
        }

       oItemB=CreateItemOnObject(sAmmoB,OBJECT_SELF,nStack);
       SetIdentified(oItemB,FALSE);

       if (nRndC > 3)
        SetDroppableFlag(oItemB,FALSE);
      }

     else if (GetHasFeat(FEAT_WEAPON_FOCUS_SLING,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SLING,oPC))
      {
       oItemA=CreateItemOnObject("nw_wbwsl001",OBJECT_SELF); //Sling
       ActionEquipItem(oItemA,INVENTORY_SLOT_RIGHTHAND);
       SetDroppableFlag(oItemA,FALSE);

       if (nLevel > 5)
        {
         AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(nWpnStr),oItemA);
         AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyMaxRangeStrengthMod(nWpnStr),oItemA);
       }

       oItemB=CreateItemOnObject(sAmmoC,OBJECT_SELF,nStack);
       SetIdentified(oItemB,FALSE);

       if (nRndC > 3)
        SetDroppableFlag(oItemB,FALSE);
      }

     else if (GetHasFeat(FEAT_GOOD_AIM,oPC))
      {
       if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_SIMPLE,oPC) || GetHasFeat(FEAT_WEAPON_PROFICIENCY_DRUID,oPC)
            || GetHasFeat(FEAT_WEAPON_PROFICIENCY_MONK,oPC))
        {
         oItemA=CreateItemOnObject("nw_wbwsl001",OBJECT_SELF); //Sling
         ActionEquipItem(oItemA,INVENTORY_SLOT_RIGHTHAND);
         SetDroppableFlag(oItemA,FALSE);

         if (nLevel > 5)
          {
           AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(nWpnStr),oItemA);
           AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyMaxRangeStrengthMod(nWpnStr),oItemA);
          }

         oItemB=CreateItemOnObject(sAmmoC,OBJECT_SELF,nStack);
         SetIdentified(oItemB,FALSE);

         if (nRndC > 3)
          SetDroppableFlag(oItemB,FALSE);
        }

       else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_MARTIAL,oPC) || GetHasFeat(FEAT_WEAPON_PROFICIENCY_ROGUE,oPC)
            || GetHasFeat(FEAT_WEAPON_PROFICIENCY_ELF,oPC))
        {
         oItemA=CreateItemOnObject("nw_wbwln001",OBJECT_SELF); //Longbow
         ActionEquipItem(oItemA,INVENTORY_SLOT_RIGHTHAND);
         SetDroppableFlag(oItemA,FALSE);

         if (nLevel > 5)
          {
           AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(nWpnStr),oItemA);
           AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyMaxRangeStrengthMod(nWpnStr),oItemA);
          }

         oItemB=CreateItemOnObject(sAmmoA,OBJECT_SELF,nStack);
         SetIdentified(oItemB,FALSE);

         if (nRndC > 3)
          SetDroppableFlag(oItemB,FALSE);
       }

       else
        {
         oItemA=CreateItemOnObject("nw_wbwxh001",OBJECT_SELF); //Heavy Crossbow
         ActionEquipItem(oItemA,INVENTORY_SLOT_RIGHTHAND);
         SetDroppableFlag(oItemA,FALSE);

        if (nLevel > 5)
          {
           AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(nWpnStr),oItemA);
           AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyMaxRangeStrengthMod(nWpnStr),oItemA);
          }

         oItemB=CreateItemOnObject(sAmmoB,OBJECT_SELF,nStack);
         SetIdentified(oItemB,FALSE);

         if (nRndC > 3)
          SetDroppableFlag(oItemB,FALSE);
        }
      }

     else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_MARTIAL,oPC) || GetHasFeat(FEAT_WEAPON_PROFICIENCY_ROGUE,oPC)
            || GetHasFeat(FEAT_WEAPON_PROFICIENCY_ELF,oPC))
      {
       oItemA=CreateItemOnObject("nw_wbwln001",OBJECT_SELF); //Longbow
       ActionEquipItem(oItemA,INVENTORY_SLOT_RIGHTHAND);
       SetDroppableFlag(oItemA,FALSE);

       if (nLevel > 5)
        {
         AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(nWpnStr),oItemA);
         AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyMaxRangeStrengthMod(nWpnStr),oItemA);
        }

       oItemB=CreateItemOnObject(sAmmoA,OBJECT_SELF,nStack);
       SetIdentified(oItemB,FALSE);

       if (nRndC > 3)
        SetDroppableFlag(oItemB,FALSE);
      }

     else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_DRUID,oPC))
      {
       oItemA=CreateItemOnObject("nw_wbwsl001",OBJECT_SELF); //Sling
       ActionEquipItem(oItemA,INVENTORY_SLOT_RIGHTHAND);
       SetDroppableFlag(oItemA,FALSE);

       if (nLevel > 5)
        {
         AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(nWpnStr),oItemA);
         AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyMaxRangeStrengthMod(nWpnStr),oItemA);
        }

       oItemB=CreateItemOnObject(sAmmoC,OBJECT_SELF,nStack);
       SetIdentified(oItemB,FALSE);

       if (nRndC > 3)
        SetDroppableFlag(oItemB,FALSE);
      }

     else
      {
       oItemA=CreateItemOnObject("nw_wbwxh001",OBJECT_SELF); //Heavy Crossbow
       ActionEquipItem(oItemA,INVENTORY_SLOT_RIGHTHAND);
       SetDroppableFlag(oItemA,FALSE);

       if (nLevel > 5)
        {
         AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(nWpnStr),oItemA);
         AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyMaxRangeStrengthMod(nWpnStr),oItemA);
        }

       oItemB=CreateItemOnObject(sAmmoB,OBJECT_SELF,nStack);
       SetIdentified(oItemB,FALSE);

       if (nRndC > 3)
        SetDroppableFlag(oItemB,FALSE);
      }
    }

   else
    {
     if (nRndA > 4)
       {
        oItemA=CreateItemOnObject("nw_wbwln001",OBJECT_SELF); //Longbow
        ActionEquipItem(oItemA,INVENTORY_SLOT_RIGHTHAND);
        SetDroppableFlag(oItemA,FALSE);

        if (nLevel > 5)
         {
          AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(nWpnStr),oItemA);
          AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyMaxRangeStrengthMod(nWpnStr),oItemA);
         }

        oItemB=CreateItemOnObject(sAmmoA,OBJECT_SELF,nStack);
        SetIdentified(oItemB,FALSE);

        if (nRndC > 3)
         SetDroppableFlag(oItemB,FALSE);
       }

     else if (nRndA > 2)
      {
       oItemA=CreateItemOnObject("nw_wbwxh001",OBJECT_SELF); //Heavy Crossbow
       ActionEquipItem(oItemA,INVENTORY_SLOT_RIGHTHAND);
       SetDroppableFlag(oItemA,FALSE);

       if (nLevel > 5)
        {
         AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(nWpnStr),oItemA);
         AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyMaxRangeStrengthMod(nWpnStr),oItemA);
        }

       oItemB=CreateItemOnObject(sAmmoB,OBJECT_SELF,nStack);
       SetIdentified(oItemB,FALSE);

       if (nRndC > 3)
        SetDroppableFlag(oItemB,FALSE);
      }

     else
      {
       oItemA=CreateItemOnObject("nw_wbwsl001",OBJECT_SELF); //Sling
       ActionEquipItem(oItemA,INVENTORY_SLOT_RIGHTHAND);
       SetDroppableFlag(oItemA,FALSE);

       if (nLevel > 5)
        {
         AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(nWpnStr),oItemA);
         AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyMaxRangeStrengthMod(nWpnStr),oItemA);
       }

       oItemB=CreateItemOnObject(sAmmoC,OBJECT_SELF,nStack);
       SetIdentified(oItemB,FALSE);

       if (nRndC > 3)
        SetDroppableFlag(oItemB,FALSE);
      }
    }
  }
}
