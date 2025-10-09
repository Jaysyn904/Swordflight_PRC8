//Check if PC is a Rogue.

#include "prc_class_const"

int StartingConditional()
{
	object oPC = GetPCSpeaker();
	
	if (GetLevelByClass(CLASS_TYPE_ROGUE,oPC)
		+GetLevelByClass(CLASS_TYPE_BEGUILER,oPC)
		+GetLevelByClass(CLASS_TYPE_NINJA,oPC)
		+GetLevelByClass(CLASS_TYPE_SCOUT,oPC)
		+GetLevelByClass(CLASS_TYPE_FACTOTUM,oPC)
		+GetLevelByClass(CLASS_TYPE_PSYCHIC_ROGUE,oPC) >= 1)
		return TRUE;

	return FALSE;
}