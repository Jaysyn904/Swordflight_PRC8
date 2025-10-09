//Check to see if character does NOT have access to the Turn Undead ability.
int StartingConditional()
{
	object oPC = GetPCSpeaker();
		
	if (GetHasFeat(FEAT_TURN_UNDEAD, oPC))
		return FALSE;	
	
/*  if(GetLevelByClass(CLASS_TYPE_CLERIC, GetPCSpeaker()) >= 1)
    return FALSE;
 if(GetLevelByClass(CLASS_TYPE_PALADIN, GetPCSpeaker()) >= 3)
    return FALSE;
 if(GetLevelByClass(CLASS_TYPE_BLACKGUARD, GetPCSpeaker()) >= 3)
    return FALSE; */

 return TRUE;
}
