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

 if (GetHasFeat(FEAT_WEAPON_FOCUS_BATTLE_AXE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_BATTLE_AXE,oPC))
  {
   CreateItemOnObject("orcaxeg001");
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_GREAT_AXE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_GREAT_AXE,oPC))
  {
   CreateItemOnObject("orcaxeg002");
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_HAND_AXE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_HAND_AXE,oPC) || GetHasFeat(FEAT_WEAPON_FINESSE,oPC))
  {
   CreateItemOnObject("orcaxeg003");
  }

  else if (GetHasFeat(FEAT_WEAPON_FOCUS_DOUBLE_AXE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_DOUBLE_AXE,oPC))
  {
   CreateItemOnObject("orcaxeg004");
  }

 else if (!GetHasFeat(FEAT_WEAPON_PROFICIENCY_MARTIAL,oPC) || GetHasFeat(FEAT_TWO_WEAPON_FIGHTING,oPC)
          || GetLevelByClass(CLASS_TYPE_RANGER,oPC) > 1)
  {
   if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_EXOTIC,oPC))
    {
     CreateItemOnObject("orcaxeg004");
    }

   else
    {
     CreateItemOnObject("orcaxeg003");
    }
  }

 else
  {
   CreateItemOnObject("orcaxeg001");
  }

 SetLocalInt(oSelf,"ONCEDONE",TRUE);
}
