//Check if PC is a priest

#include "prc_class_const"

int StartingConditional()
{
	object oPC=GetPCSpeaker();

	if (GetLevelByClass(CLASS_TYPE_CLERIC,oPC) >= 1)
		return TRUE;

	if (GetLevelByClass(CLASS_TYPE_DRUID,oPC) >= 1)
		return TRUE;

	if(GetLevelByClass(CLASS_TYPE_SHAMAN,oPC) >= 1)
		return TRUE;
	
	if(GetLevelByClass(CLASS_TYPE_FAVOURED_SOUL,oPC) >= 1)
		return TRUE;
	
	if(GetLevelByClass(CLASS_TYPE_HEALER,oPC) >= 1)
		return TRUE;

	if(GetLevelByClass(CLASS_TYPE_ARCHIVIST,oPC) >= 1)
		return TRUE;		
	
 return FALSE;
}
