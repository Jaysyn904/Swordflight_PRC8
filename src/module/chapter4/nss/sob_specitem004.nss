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

 if (GetHasFeat(FEAT_WEAPON_FOCUS_SPEAR,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SPEAR,oPC))
  CreateItemOnObject("holyvengspear001");

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_LIGHT_MACE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LIGHT_MACE,oPC))
  CreateItemOnObject("holyvengmace001");

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_MORNING_STAR,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_MORNING_STAR,oPC))
  CreateItemOnObject("holyvengstar001");

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_KAMA,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_KAMA,oPC)
     || GetHasFeat(FEAT_WEAPON_PROFICIENCY_MONK,oPC))
  CreateItemOnObject("holyvengkama001");

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_KUKRI,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_KUKRI,oPC)
     || GetHasFeat(FEAT_WEAPON_PROFICIENCY_EXOTIC,oPC))
  CreateItemOnObject("holyvengkukri001");

 else if (GetHasFeat(FEAT_WEAPON_FINESSE,oPC))
   CreateItemOnObject("holyvengmace001");

 else
  CreateItemOnObject("holyvengstar001");

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
