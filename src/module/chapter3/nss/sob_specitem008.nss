//Place in OnDeath and OnOpen slots.

#include "NW_O2_CONINCLUDE"

void main()
{
 object oPC=GetLastOpener();
 int nAsc=GetAssociateType(oPC);
 object oSelf=OBJECT_SELF;
 int nDone=GetLocalInt(oSelf,"ONCEDONE");
 //string sTag=GetLocalString(OBJECT_SELF,"MYITEM");

 if (nAsc != ASSOCIATE_TYPE_NONE)
  {
   oPC=GetMaster(oPC);
  }

 if (nDone==TRUE)
  return;

 if (GetHasFeat(FEAT_WEAPON_FOCUS_GREAT_SWORD,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_GREAT_SWORD,oPC))
  {
   CreateItemOnObject("sandarsword002");
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_BASTARD_SWORD,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_BASTARD_SWORD,oPC))
  {
   CreateItemOnObject("sandarsword003");
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_SHORT_SWORD,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SHORT_SWORD,oPC) || GetHasFeat(FEAT_WEAPON_FINESSE,oPC))
  {
   CreateItemOnObject("sandarsword004");
  }

 else if (!GetHasFeat(FEAT_WEAPON_PROFICIENCY_MARTIAL,oPC) && GetHasFeat(FEAT_WEAPON_PROFICIENCY_EXOTIC))
  {
   CreateItemOnObject("sandarsword003");
  }

 else if (!GetHasFeat(FEAT_WEAPON_PROFICIENCY_MARTIAL,oPC) && GetHasFeat(FEAT_WEAPON_PROFICIENCY_ROGUE))
  {
   CreateItemOnObject("sandarsword004");
  }

 else
  {
   CreateItemOnObject("sandarsword001");
  }

 SetLocalInt(oSelf,"ONCEDONE",TRUE);
}
