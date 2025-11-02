//Randomly supply and equip different types of ranged weapons, with random enhancements for more randomness
//Drider Version

const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser = GetUserDefinedEventNumber();
 object oPC=GetFirstPC();
 object oItemA;
 object oItemB;
 int nRnd=Random(7)+1;
 int nStack=Random(33)+11;
 int nLevel=GetHitDice(OBJECT_SELF);
 string sAmmoA="poisonarrow001";
 string sAmmoB="poisonbolt001";
 string sAmmoC="pestbullet001";
 //string sAmmoC="nw_wammbu002"; //Bullets of Screaming
 effect eUvis=ExtraordinaryEffect(EffectUltravision());
 int nWpnStr=Random(4)+1;

 if (nLevel > 20)
  nWpnStr=nWpnStr+d2();

 if (GetHasFeat(FEAT_POINT_BLANK_SHOT,oPC) || GetHasFeat(FEAT_ZEN_ARCHERY,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_SHORTBOW,oPC)
     || GetHasFeat(FEAT_WEAPON_FOCUS_LONGBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SHORTBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LONGBOW,oPC)
     || GetHasFeat(FEAT_RAPID_SHOT,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_LIGHT_CROSSBOW,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_HEAVY_CROSSBOW,oPC)
     || GetHasFeat(FEAT_IMPROVED_CRITICAL_LIGHT_CROSSBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_HEAVY_CROSSBOW,oPC)
     || GetHasFeat(FEAT_RAPID_RELOAD,oPC)|| GetHasFeat(FEAT_WEAPON_FOCUS_SLING,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SLING,oPC))
   {
    nStack=(nStack*2)+10;
   }

  if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
  {
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eUvis,OBJECT_SELF);

   if (nRnd < 3)
    {
     oItemA=CreateItemOnObject("nw_wbwxh001",OBJECT_SELF); //Heavy Crossbow
     ActionEquipItem(oItemA,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oItemA,FALSE);

     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(nWpnStr),oItemA);
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyMaxRangeStrengthMod(nWpnStr),oItemA);

     oItemB=CreateItemOnObject(sAmmoA,OBJECT_SELF,nStack);
     SetIdentified(oItemB,FALSE);
    }

   else if (nRnd > 5)
    {
     oItemA=CreateItemOnObject("nw_wbwsl001",OBJECT_SELF); //Sling
     ActionEquipItem(oItemA,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oItemA,FALSE);

     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(nWpnStr),oItemA);
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyMaxRangeStrengthMod(nWpnStr),oItemA);

     oItemB=CreateItemOnObject(sAmmoC,OBJECT_SELF,nStack);
     SetIdentified(oItemB,FALSE);
    }

   else
    {
     oItemA=CreateItemOnObject("nw_wbwln001",OBJECT_SELF); //Longbow
     ActionEquipItem(oItemA,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oItemA,FALSE);

     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(nWpnStr),oItemA);
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyMaxRangeStrengthMod(nWpnStr),oItemA);

     oItemB=CreateItemOnObject(sAmmoB,OBJECT_SELF,nStack);
     SetIdentified(oItemB,FALSE);
    }
  }
}
