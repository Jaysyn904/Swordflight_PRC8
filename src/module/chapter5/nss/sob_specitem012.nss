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


 if (GetHasFeat(FEAT_WEAPON_FOCUS_HALBERD,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_HALBERD,oPC))
  CreateItemOnObject("perpoleaxe002");

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_GREAT_AXE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_GREAT_AXE,oPC))
  CreateItemOnObject("perpoleaxe001");

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_DOUBLE_AXE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_DOUBLE_AXE,oPC))
  {
   if (nAlign==ALIGNMENT_GOOD)
    CreateItemOnObject("sentaxe2005");

   else
    CreateItemOnObject("iluskaxe2005");
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_DWAXE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_DWAXE,oPC))
  {
   if (nAlign==ALIGNMENT_GOOD)
    CreateItemOnObject("sentaxed005");

   else
    CreateItemOnObject("iluskaxed005");
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_BATTLE_AXE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_BATTLE_AXE,oPC))
  {
   if (nAlign==ALIGNMENT_GOOD)
    CreateItemOnObject("sentaxeb005");

   else
    CreateItemOnObject("iluskaxeb005");
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_HAND_AXE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_HAND_AXE,oPC))
  {
   if (nAlign==ALIGNMENT_GOOD)
    CreateItemOnObject("sentaxeh005");

   else
    CreateItemOnObject("iluskaxeh005");
  }

 else if (GetHasFeat(FEAT_WEAPON_FINESSE,oPC))
  {
   if (nAlign==ALIGNMENT_GOOD)
    CreateItemOnObject("sentaxeh005");

   else
    CreateItemOnObject("iluskaxeh005");
  }

 else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_EXOTIC,oPC))
  {
   if (nAlign==ALIGNMENT_GOOD)
    CreateItemOnObject("sentaxed005");

   else
    CreateItemOnObject("iluskaxed005");
  }

 else if (d2()==2)
  {
   if (nAlign==ALIGNMENT_GOOD)
    CreateItemOnObject("sentaxeb005");

   else
    CreateItemOnObject("iluskaxeb005");
  }

 else
  CreateItemOnObject("perpoleaxe002");

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
