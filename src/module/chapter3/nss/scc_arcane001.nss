//Check if PC is an arcane spellcaster

#include "prc_class_const"

int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetLevelByClass(CLASS_TYPE_WIZARD, oPC)
				+GetLevelByClass(CLASS_TYPE_PALEMASTER, oPC)
				+GetLevelByClass(CLASS_TYPE_BARD, oPC)
				+GetLevelByClass(CLASS_TYPE_SORCERER, oPC)	 
				+GetLevelByClass(CLASS_TYPE_BEGUILER, oPC)
				+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER, oPC)
				+GetLevelByClass(CLASS_TYPE_DUSKBLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_HEXBLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_WARMAGE, oPC)
				+GetLevelByClass(CLASS_TYPE_WARLOCK, oPC)
				+GetLevelByClass(CLASS_TYPE_DRAGONFIRE_ADEPT, oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOWCASTER, oPC) >= 1)
  return TRUE;

 return FALSE;
}
