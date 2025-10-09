//Check if PC is a shifter

#include "prc_class_const"

int StartingConditional()
{
	object oPC=GetPCSpeaker();

	if (GetLevelByClass(CLASS_TYPE_SHIFTER,oPC))
		return TRUE;

	if (GetLevelByClass(CLASS_TYPE_PNP_SHIFTER,oPC))
		return TRUE;

	if (GetLevelByClass(CLASS_TYPE_WEREWOLF,oPC))
		return TRUE;

	return FALSE;
}
