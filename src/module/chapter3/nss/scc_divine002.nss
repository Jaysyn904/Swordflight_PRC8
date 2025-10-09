//Check if PC has divinely granted powers (evil version).

#include "prc_class_const"

int StartingConditional()
{
 object oPC=GetPCSpeaker();

	if(GetLevelByClass(CLASS_TYPE_ARCHIVIST,oPC) >= 1)
		return TRUE;	

	if (GetLevelByClass(CLASS_TYPE_CLERIC,oPC) >= 1)
		return TRUE;

	if (GetLevelByClass(CLASS_TYPE_DRUID,oPC) >= 1)
		return TRUE;

	if (GetLevelByClass(CLASS_TYPE_BLACKGUARD,oPC) >= 1)
		return TRUE;

	if(GetLevelByClass(CLASS_TYPE_FAVOURED_SOUL,oPC) >= 1)
		return TRUE;
	
	if(GetLevelByClass(CLASS_TYPE_SHAMAN,oPC) >= 1)
		return TRUE;
	
	if(GetLevelByClass(CLASS_TYPE_SOHEI,oPC) >= 4)
		return TRUE;

	if (GetLevelByClass(CLASS_TYPE_RANGER,oPC) >= 4)
		return TRUE;

 return FALSE;
}
