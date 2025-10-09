//Check if PC is a Harper Scout, and thus presumably a member of that organization

#include "prc_class_const"

int StartingConditional()
{
	object oPC=GetPCSpeaker();

	if (GetLevelByClass(CLASS_TYPE_HARPER,oPC) >= 1)
		return TRUE;
		
	if (GetLevelByClass(CLASS_TYPE_HARPERMAGE,oPC) >= 1)
		return TRUE;
			
	if (GetLevelByClass(CLASS_TYPE_MASTER_HARPER,oPC) >= 1)
		return TRUE;
		
	return FALSE;
}