//Creates special elven blade, tailored to PC's feats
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

 if (GetHasFeat(FEAT_WEAPON_FOCUS_LONG_SWORD,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LONG_SWORD,oPC))
  {
   CreateItemOnObject("elfsword001");
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_TWO_BLADED_SWORD,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_TWO_BLADED_SWORD,oPC))
  {
   CreateItemOnObject("elfsword002");
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_RAPIER,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_RAPIER,oPC))
  {
   CreateItemOnObject("elfsword003");
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_SHORT_SWORD,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SHORT_SWORD,oPC))
  {
   CreateItemOnObject("elfsword004");
  }

 else if (GetHasFeat(FEAT_TWO_WEAPON_FIGHTING,oPC) || GetLevelByClass(CLASS_TYPE_RANGER,oPC) > 1)
  {
   if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_EXOTIC,oPC) && !GetHasFeat(FEAT_WEAPON_FINESSE,oPC))
    {
     CreateItemOnObject("elfsword002");
    }

   else
    {
     CreateItemOnObject("elfsword004");
    }
  }

 else if (!GetHasFeat(FEAT_WEAPON_PROFICIENCY_MARTIAL,oPC) && !GetHasFeat(FEAT_WEAPON_PROFICIENCY_ELF,oPC)
          && GetHasFeat(FEAT_WEAPON_PROFICIENCY_ROGUE))

  {
   CreateItemOnObject("elfsword003");
  }

 else if (GetHasFeat(FEAT_WEAPON_FINESSE,oPC))
  {
   CreateItemOnObject("elfsword003");
  }

 else
  {
   CreateItemOnObject("elfsword001");
  }

 SetLocalInt(oSelf,"ONCEDONE",TRUE);
}
