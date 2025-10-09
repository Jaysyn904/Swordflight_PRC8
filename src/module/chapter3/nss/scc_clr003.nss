//Check if player is a good-aligned cleric or clerical-related class.

#include "prc_class_const"

int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetAlignmentGoodEvil(oPC) != ALIGNMENT_GOOD)
    return FALSE;


	if (GetLevelByClass(CLASS_TYPE_ARCHIVIST, GetPCSpeaker()) >= 1)
		return TRUE;
   
    if (GetLevelByClass(CLASS_TYPE_CLERIC, GetPCSpeaker()) >= 1)
		return TRUE;
   
	if (GetLevelByClass(CLASS_TYPE_FAVOURED_SOUL, GetPCSpeaker()) >= 1)	   
		return TRUE;
	
	if (GetLevelByClass(CLASS_TYPE_HEALER, GetPCSpeaker()) >= 1)
		return TRUE;

	if (GetLevelByClass(CLASS_TYPE_SHAMAN, GetPCSpeaker()) >= 1)
		return TRUE;		

 return FALSE;
}
