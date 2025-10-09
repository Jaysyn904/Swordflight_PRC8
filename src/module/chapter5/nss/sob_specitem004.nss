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

 /*if (GetHasFeat(FEAT_WEAPON_FOCUS_STAFF,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_STAFF,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_GREAT_AXE,oPC)
     || GetHasFeat(FEAT_IMPROVED_CRITICAL_GREAT_AXE,oPC) ||GetHasFeat(FEAT_WEAPON_FOCUS_GREAT_SWORD,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_GREAT_SWORD,oPC)
     || GetHasFeat(FEAT_WEAPON_FOCUS_HEAVY_FLAIL,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_HEAVY_FLAIL,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_SCYTHE,oPC)
     || GetHasFeat(FEAT_IMPROVED_CRITICAL_SCYTHE,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_SPEAR,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SPEAR,oPC)
     || GetHasFeat(FEAT_WEAPON_FOCUS_HALBERD,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_HALBERD,oPC) ||GetHasFeat(FEAT_WEAPON_FOCUS_TRIDENT,oPC)
     || GetHasFeat(FEAT_IMPROVED_CRITICAL_TRIDENT,oPC))

  CreateItemOnObject("monkstaff005");

 else
  CreateItemOnObject("monkkama005");*/

 if (GetHasFeat(FEAT_GOOD_AIM,oPC) || GetHasFeat(FEAT_BATTLE_TRAINING_VERSUS_REPTILIANS,oPC))
  CreateItemOnObject("monkclub005");

 else
  CreateItemOnObject("monkstaff005");

 if (nAlign==ALIGNMENT_EVIL)
  {
   object oStarA=CreateItemOnObject("manytalon005",OBJECT_SELF,50);
   SetIdentified(oStarA,TRUE);
  }

 else
  {
   object oStarB=CreateItemOnObject("ojydostar005",OBJECT_SELF,50);
   SetIdentified(oStarB,TRUE);
  }

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
