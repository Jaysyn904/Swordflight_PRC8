#include "NW_O2_CONINCLUDE"

void main()
{
 object oPC=GetLastOpener();
 int nAsc=GetAssociateType(oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nAsc != ASSOCIATE_TYPE_NONE)
  {
   oPC=GetMaster(oPC);
  }

 if (nDone==TRUE)
  return;

 if (GetHasFeat(FEAT_WEAPON_FOCUS_DIRE_MACE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_DIRE_MACE,oPC))
  CreateItemOnObject("undeathundoer004");

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_SPEAR,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SPEAR,oPC))
   CreateItemOnObject("vampkiller004");

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_LIGHT_HAMMER,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LIGHT_HAMMER,oPC))
   CreateItemOnObject("tombbreaker004");

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_LIGHT_MACE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LIGHT_MACE,oPC))
  CreateItemOnObject("disruptmace005");

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_HAND_AXE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_HAND_AXE,oPC))
   CreateItemOnObject("ghoulaxe004");

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_CLUB,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_CLUB,oPC))
   CreateItemOnObject("disruptclub003");

 else if (GetHasFeat(FEAT_BATTLE_TRAINING_VERSUS_REPTILIANS,oPC) || GetHasFeat(FEAT_GOOD_AIM,oPC) || GetHasFeat(FEAT_WEAPON_FINESSE,oPC))
  {
   if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_MARTIAL,oPC))
    CreateItemOnObject("tombbreaker004");

   else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_SIMPLE,oPC) || GetHasFeat(FEAT_WEAPON_PROFICIENCY_ROGUE,oPC))
    CreateItemOnObject("disruptmace005");

   else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_MONK,oPC))
    CreateItemOnObject("ghoulaxe004");

   else
    CreateItemOnObject("disruptclub003");
  }

 else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_EXOTIC,oPC) && GetHasFeat(FEAT_IMPROVED_TWO_WEAPON_FIGHTING,oPC))
  CreateItemOnObject("undeathundoer004");

 else
  CreateItemOnObject("vampkiller004");

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
