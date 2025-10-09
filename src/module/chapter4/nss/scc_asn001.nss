//Check if PC is an assassin.

#include "prc_class_const"

int StartingConditional()
{
 	object oPC = GetPCSpeaker();
	
	int iAsn = (GetLevelByClass(CLASS_TYPE_ASSASSIN,oPC)
				+GetLevelByClass(CLASS_TYPE_GHOST_FACED_KILLER,oPC)
				+GetLevelByClass(CLASS_TYPE_NINJA_SPY,oPC));
				
				
	if (iAsn >= 1)
		return TRUE;

	return FALSE;
}