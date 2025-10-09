//:: Check if PC is member of a roguish base class.

#include "prc_class_const"

int StartingConditional()
{
	if (GetLevelByClass(CLASS_TYPE_ROGUE, GetPCSpeaker()) >= 1)
		return TRUE;

	if (GetLevelByClass(CLASS_TYPE_SCOUT, GetPCSpeaker()) >= 1)
		return TRUE;

	if (GetLevelByClass(CLASS_TYPE_FACTOTUM, GetPCSpeaker()) >= 1)
		return TRUE;

	if (GetLevelByClass(CLASS_TYPE_NINJA, GetPCSpeaker()) >= 1)
		return TRUE;		
		
	if (GetLevelByClass(CLASS_TYPE_BEGUILER, GetPCSpeaker()) >= 1)
		return TRUE;
		
	if (GetLevelByClass(CLASS_TYPE_PSYCHIC_ROGUE, GetPCSpeaker()) >= 1)
		return TRUE;			
		
	return FALSE;
}
