//Check if player is a non-evil cleric, paladin, healer or favored soul

#include "prc_class_const"

int StartingConditional()
{
	object oPC=GetPCSpeaker();
	int nAlign=GetAlignmentGoodEvil(oPC);
	int nClass;
 
	nClass = GetLevelByClass(CLASS_TYPE_CLERIC, oPC)
			+GetLevelByClass(CLASS_TYPE_PALADIN, oPC);
			+GetLevelByClass(CLASS_TYPE_ARCHIVIST, oPC);
			+GetLevelByClass(CLASS_TYPE_HEALER, oPC);
			+GetLevelByClass(CLASS_TYPE_SHAMAN, oPC);
			+GetLevelByClass(CLASS_TYPE_FAVOURED_SOUL, oPC);	
			+GetLevelByClass(CLASS_TYPE_SOHEI, oPC);
			

	if (nAlign == ALIGNMENT_EVIL)
		return FALSE;

	if(nClass >= 1)
		return TRUE;

	return FALSE;
}
