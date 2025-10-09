#include "prc_class_const"

int StartingConditional()
{
	object oPC = GetPCSpeaker();
	
	int nDone = GetLocalInt(GetModule(),"GHOULHUNT");


	if (nDone > 0)
		return FALSE;

	if (GetHasFeat(FEAT_TURN_UNDEAD, oPC))
		return TRUE;

	/*  if(GetLevelByClass(CLASS_TYPE_CLERIC,oPC) >= 1)
	return TRUE;

	if(GetLevelByClass(CLASS_TYPE_PALADIN,oPC) >= 3)
	return TRUE;

	if(GetLevelByClass(CLASS_TYPE_BLACKGUARD,oPC) >= 3)
	return TRUE; */


	return FALSE;
}
