//Provide some extra gold to players whose feats suggest they will want to purchase weapon types only available at great expense.

#include "NW_O2_CONINCLUDE"
#include "prc_inc_racial"

void main()
{
 object oPC=GetLastOpener();
 int nAsc=GetAssociateType(oPC);
 object oSelf=OBJECT_SELF;
 int nDone=GetLocalInt(oSelf,"ONCEDONE");
 //int nAsn=GetLevelByClass(CLASS_TYPE_ASSASSIN,oPC);
 int nWiz=GetLevelByClass(CLASS_TYPE_WIZARD,oPC);
 int nRnd;

 if (nAsc != ASSOCIATE_TYPE_NONE)
  {
   oPC=GetMaster(oPC);
  }

 if (nDone==TRUE)
  return;

 if (GetHasFeat(FEAT_WEAPON_FOCUS_CLUB,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_LIGHT_FLAIL,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_SICKLE,oPC)
     || GetHasFeat(FEAT_IMPROVED_CRITICAL_CLUB,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LIGHT_FLAIL,oPC)
     || GetHasFeat(FEAT_IMPROVED_CRITICAL_SICKLE,oPC) || nWiz >= 1)
  {
   nRnd=3000+d100(2)+d10();
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_DIRE_MACE,oPC) ||  GetHasFeat(FEAT_WEAPON_FOCUS_HEAVY_FLAIL,oPC)|| GetHasFeat(FEAT_WEAPON_FOCUS_LIGHT_MACE,oPC)
          || GetHasFeat(FEAT_WEAPON_FOCUS_LONG_SWORD,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_SHORTBOW,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_WAR_HAMMER,oPC)
          || GetHasFeat(FEAT_WEAPON_FOCUS_BASTARD_SWORD,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_BASTARD_SWORD,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_DIRE_MACE,oPC)
          || GetHasFeat(FEAT_IMPROVED_CRITICAL_HEAVY_FLAIL,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LIGHT_MACE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LONG_SWORD,oPC)
          || GetHasFeat(FEAT_IMPROVED_CRITICAL_SHORTBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_WAR_HAMMER,oPC))
  {
   nRnd=2000+d100(2)+d20(5)+d10();
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_SLING,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_LIGHT_CROSSBOW,oPC)
          || GetHasFeat(FEAT_IMPROVED_CRITICAL_SLING,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LIGHT_CROSSBOW,oPC))
  {
   nRnd=1000+d100(2)+d20(5)+d10();
  }

 else if (MyPRCGetRacialType(oPC)==RACIAL_TYPE_DWARF && GetHasFeat(FEAT_WEAPON_FOCUS_DWAXE,oPC))
  {
   nRnd=600+d100(4)+d20(5)+d10();
  }

 else
  {
   nRnd=d100(2)+d20(5)+d10();
  }

 CreateItemOnObject("nw_it_gold001",oSelf,nRnd);
 SetLocalInt(oSelf,"ONCEDONE",TRUE);
}
