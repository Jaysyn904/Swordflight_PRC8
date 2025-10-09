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

 if (GetHasFeat(FEAT_WEAPON_FOCUS_LIGHT_FLAIL,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LIGHT_FLAIL,oPC))
  CreateItemOnObject("flameflaill005");

 else
  CreateItemOnObject("flameflailh005");

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
