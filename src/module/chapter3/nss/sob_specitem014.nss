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

 if (GetHasFeat(FEAT_WEAPON_FOCUS_HEAVY_CROSSBOW,oPC) || GetHasFeat (FEAT_IMPROVED_CRITICAL_HEAVY_CROSSBOW,oPC))
  CreateItemOnObject("gnomexbowh004");

 else
  CreateItemOnObject("gnomexbowl004");

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
