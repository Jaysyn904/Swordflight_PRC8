//Randomly supply and equip different types of ranged weapons, with enhancements scaled to level, and with "Burning" ammunition
const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser = GetUserDefinedEventNumber();
 object oPC=GetFirstPC();
 int nStack=Random(30)+15;
 object oItemA;
 object oItemB;
 int nRnd=d2();
 int nLevel=GetHitDice(OBJECT_SELF);
 int nWpnStr=nLevel/7;
 string sAmmoA="burnarrow001";
 string sAmmoB="burnbolt001";
 string sAmmoC="burnbullet001";

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
  {
   /*if ( GetHasFeat(FEAT_WEAPON_FOCUS_SHORTBOW,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_LONGBOW,oPC)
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

     oItemB=CreateItemOnObject(sAmmoA,OBJECT_SELF,99);
     SetIdentified(oItemB,FALSE);
    }*/

   if (GetHasFeat(FEAT_WEAPON_FOCUS_LIGHT_CROSSBOW,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_HEAVY_CROSSBOW,oPC)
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

     oItemB=CreateItemOnObject(sAmmoB,OBJECT_SELF,nStack+65);
     SetIdentified(oItemB,FALSE);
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

     oItemB=CreateItemOnObject(sAmmoC,OBJECT_SELF,nStack+65);
     SetIdentified(oItemB,FALSE);
    }

   else if (nRnd==1)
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
    }
  }
}
