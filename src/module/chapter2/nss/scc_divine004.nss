//Check to see if character has a class that can cast healing spells.
//Note Rangers only qualify if they are of level 4 or higher.

#include "prc_class_const"

int StartingConditional()
{
	object oPC=GetPCSpeaker(); 
 
 	if(GetLevelByClass(CLASS_TYPE_CLERIC, oPC) >= 1)
		return TRUE;

	if(GetLevelByClass(CLASS_TYPE_DRUID, oPC) >= 1)
		return TRUE;
		
	if(GetLevelByClass(CLASS_TYPE_PALADIN, oPC) >= 1)
		return TRUE;
		
	if(GetLevelByClass(CLASS_TYPE_BLACKGUARD, oPC) >= 1)
		return TRUE;
		
	if(GetLevelByClass(CLASS_TYPE_RANGER, oPC) >= 4)
		return TRUE;
		
	if(GetLevelByClass(CLASS_TYPE_ARCHIVIST, oPC) >= 1)
		return TRUE;
	
	if(GetLevelByClass(CLASS_TYPE_FAVOURED_SOUL, oPC) >= 1)
		return TRUE;
		
	if(GetLevelByClass(CLASS_TYPE_HEALER, oPC) >= 1)
		return TRUE;
		
	if(GetLevelByClass(CLASS_TYPE_KNIGHT_MIDDLECIRCLE, oPC) >= 1)
		return TRUE;
		
	if(GetLevelByClass(CLASS_TYPE_KNIGHT_WEAVE, oPC) >= 1)
		return TRUE;
		
	if(GetLevelByClass(CLASS_TYPE_OCULAR, oPC) >= 1)
		return TRUE;
		
	if(GetLevelByClass(CLASS_TYPE_SHAMAN, oPC) >= 1)
		return TRUE;
		
	if(GetLevelByClass(CLASS_TYPE_SOLDIER_OF_LIGHT, oPC) >= 1)
		return TRUE;
		
	if(GetLevelByClass(CLASS_TYPE_UR_PRIEST, oPC) >= 1)
		return TRUE;
		
	if(GetLevelByClass(CLASS_TYPE_BARD, oPC) >= 2)
		return TRUE;

	if(GetLevelByClass(CLASS_TYPE_ARCHIVIST, oPC) >= 1)
		return TRUE;
		

	return FALSE;
}
