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

 if (GetHasFeat(FEAT_WEAPON_FOCUS_DAGGER,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_DAGGER,oPC))
  {
   CreateItemOnObject("hlfblade001");
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_SHORT_SWORD,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SHORT_SWORD,oPC))
  {
   CreateItemOnObject("hlfblade002");
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_LONG_SWORD,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LONG_SWORD,oPC))
  {
   CreateItemOnObject("hlfblade003");
  }

  else if (GetHasFeat(FEAT_WEAPON_FOCUS_BASTARD_SWORD,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_BASTARD_SWORD,oPC))
  {
   CreateItemOnObject("hlfblade004");
  }

 else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_MARTIAL,oPC) || GetHasFeat(FEAT_WEAPON_PROFICIENCY_ROGUE,oPC))
  {
   CreateItemOnObject("hlfblade002");
  }

 else
  {
   CreateItemOnObject("hlfblade001");
  }

 SetLocalInt(oSelf,"ONCEDONE",TRUE);
}
