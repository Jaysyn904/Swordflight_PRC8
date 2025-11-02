//Check to see if character has the Turn Undead ability.

#include "prc_inc_template"

int StartingConditional()
{
	object oPC = GetPCSpeaker();
	
	if (GetHasFeat(FEAT_TURN_UNDEAD, oPC))
		return TRUE;

	if(GetHasTemplate(TEMPLATE_ARCHLICH, GetPCSpeaker()) >= 1)
		return TRUE;
		
	if(GetHasTemplate(TEMPLATE_BAELNORN, GetPCSpeaker()) >= 1)
		return TRUE;				
	
	return FALSE;
}
