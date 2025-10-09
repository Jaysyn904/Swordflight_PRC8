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


 if (GetHasFeat(FEAT_WEAPON_FOCUS_LONGBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LONGBOW,oPC))
   CreateItemOnObject("northbowl005");

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_LIGHT_CROSSBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LIGHT_CROSSBOW,oPC))
  CreateItemOnObject("mrdrxbowl005");

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_HEAVY_CROSSBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_HEAVY_CROSSBOW,oPC)
           || GetHasFeat(FEAT_RAPID_RELOAD,oPC))
  CreateItemOnObject("mstrxbow005");

 else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_MARTIAL,oPC) || GetHasFeat(FEAT_WEAPON_PROFICIENCY_ROGUE,oPC)
           || GetHasFeat(FEAT_WEAPON_PROFICIENCY_ELF,oPC))
  CreateItemOnObject("northbows005");

 else
  CreateItemOnObject("mstrxbow005");

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
