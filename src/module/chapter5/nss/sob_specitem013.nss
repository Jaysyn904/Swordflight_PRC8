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

 int nAlign=GetAlignmentGoodEvil(oPC);

 if (nDone==TRUE)
  return;

 if (GetHasFeat(FEAT_WEAPON_FOCUS_WAR_HAMMER,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_WAR_HAMMER,oPC))
  CreateItemOnObject("thunderhamr005");

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_LIGHT_HAMMER,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LIGHT_HAMMER,oPC) || GetHasFeat(FEAT_WEAPON_FINESSE,oPC))
  CreateItemOnObject("thunderhamrl005");

 else if (d2()==2)
  CreateItemOnObject("thunderhamr005");

 else
  CreateItemOnObject("thunderhamrl005");

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
