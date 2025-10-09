//Check if PC is an arcane spellcaster, bards excluded.
//Also includes random factor.
#include "prc_class_const"

int StartingConditional()
{
 int nRnd=d6();
 object oPC=GetPCSpeaker();

int iArcane	= GetLevelByClass(CLASS_TYPE_WIZARD, oPC)
			+ GetLevelByClass(CLASS_TYPE_SORCERER, oPC)
			+ GetLevelByClass(CLASS_TYPE_DRAGONFIRE_ADEPT, oPC)
			+ GetLevelByClass(CLASS_TYPE_DRAGON_SHAMAN, oPC)			
			+ GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER, oPC)
			+ GetLevelByClass(CLASS_TYPE_BEGUILER, oPC)
			+ GetLevelByClass(CLASS_TYPE_SHADOWCASTER, oPC)
			+ GetLevelByClass(CLASS_TYPE_WARMAGE, oPC)
			+ GetLevelByClass(CLASS_TYPE_BINDER, oPC)
			+ GetLevelByClass(CLASS_TYPE_TRUENAMER, oPC)			
			+ GetLevelByClass(CLASS_TYPE_WARLOCK, oPC);		
			
 if (nRnd >1)
  return FALSE;

 if (iArcane >= 1)
  return TRUE;

 return FALSE;
}