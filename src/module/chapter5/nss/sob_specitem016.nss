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

 int nAlignA=GetAlignmentGoodEvil(oPC);
 int nAlignB=GetAlignmentLawChaos(oPC);

 if (nDone==TRUE)
  return;

 if (GetHasFeat(FEAT_WEAPON_FOCUS_TRIDENT,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_TRIDENT,oPC))
  {
   CreateItemOnObject("elemtrident005");
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_SPEAR,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SPEAR,oPC))
  {
   if (nAlignA==ALIGNMENT_NEUTRAL || nAlignB==ALIGNMENT_NEUTRAL)
    CreateItemOnObject("stormspear005");

   else
    CreateItemOnObject("witherspear005");
  }

 else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_EXOTIC,oPC))
  {
   if (nAlignA==ALIGNMENT_GOOD)
    CreateItemOnObject("giantscythe002");

   else if (nAlignA==ALIGNMENT_EVIL)
    CreateItemOnObject("dthmaidscythe002");

   else
    CreateItemOnObject("natscythe002");
  }

 else
  {
   if (nAlignA==ALIGNMENT_NEUTRAL || nAlignB==ALIGNMENT_NEUTRAL)
    CreateItemOnObject("stormspear005");

   else
    CreateItemOnObject("witherspear005");
  }

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
