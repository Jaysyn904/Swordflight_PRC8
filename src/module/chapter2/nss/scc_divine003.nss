//Check to see if character has a class that potentially gives access to the Turn Undead ability.

#include "prc_class_const"
#include "prc_inc_template"

int StartingConditional()
{
	if(GetLevelByClass(CLASS_TYPE_CLERIC, GetPCSpeaker()) >= 1)
		return TRUE;
	
	if(GetLevelByClass(CLASS_TYPE_PALADIN, GetPCSpeaker()) >= 1)
		return TRUE;
	
	if(GetLevelByClass(CLASS_TYPE_BLACKGUARD, GetPCSpeaker()) >= 1)
		return TRUE;
	
	if(GetLevelByClass(CLASS_TYPE_FACTOTUM, GetPCSpeaker()) >= 1)
		return TRUE;
	
	if(GetLevelByClass(CLASS_TYPE_UR_PRIEST, GetPCSpeaker()) >= 1)
		return TRUE;	
		
	if(GetLevelByClass(CLASS_TYPE_SHAMAN, GetPCSpeaker()) >= 1)
		return TRUE;

	if(GetLevelByClass(CLASS_TYPE_SOLDIER_OF_LIGHT, GetPCSpeaker()) >= 1)
		return TRUE;
	
	if(GetLevelByClass(CLASS_TYPE_SACREDPURIFIER, GetPCSpeaker()) >= 1)
		return TRUE;
	
	if(GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER, GetPCSpeaker()) >= 1)
		return TRUE;
	
	if(GetHasTemplate(TEMPLATE_ARCHLICH, GetPCSpeaker()) >= 1)
		return TRUE;	

	return FALSE;
}
