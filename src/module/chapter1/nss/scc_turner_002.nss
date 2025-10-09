//Check if PC is a cleric, paladin or blackguard
//(i.e., a class possibly capable of turning undead)

#include "prc_class_const"

int StartingConditional()
{
 object oPC=GetPCSpeaker();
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

 return FALSE;
}
