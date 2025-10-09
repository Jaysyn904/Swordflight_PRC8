//Check if PC is NOT a monk.

#include "prc_class_const"

int StartingConditional()
{
	if (GetLevelByClass(CLASS_TYPE_MONK, GetPCSpeaker()) >= 1)
		return FALSE;

	if (GetLevelByClass(CLASS_TYPE_SWORDSAGE, GetPCSpeaker()) >= 1)
		return FALSE;

	if (GetLevelByClass(CLASS_TYPE_SOHEI, GetPCSpeaker()) >= 1)
		return FALSE;

	if (GetLevelByClass(CLASS_TYPE_INITIATE_DRACONIC, GetPCSpeaker()) >= 1)
		return FALSE;

	if (GetLevelByClass(CLASS_TYPE_RED_AVENGER, GetPCSpeaker()) >= 1)
		return FALSE;

	if (GetLevelByClass(CLASS_TYPE_SACREDFIST, GetPCSpeaker()) >= 1)
		return FALSE;

	if (GetLevelByClass(CLASS_TYPE_SHOU, GetPCSpeaker()) >= 1)
		return FALSE;

	if (GetLevelByClass(CLASS_TYPE_HENSHIN_MYSTIC, GetPCSpeaker()) >= 1)
		return FALSE;

	if (GetLevelByClass(CLASS_TYPE_DRUNKEN_MASTER, GetPCSpeaker()) >= 1)
		return FALSE;

	if (GetLevelByClass(CLASS_TYPE_FIST_OF_ZUOKEN, GetPCSpeaker()) >= 1)
		return FALSE;

	if (GetLevelByClass(CLASS_TYPE_ENLIGHTENEDFIST, GetPCSpeaker()) >= 1)
		return FALSE;

	if (GetLevelByClass(CLASS_TYPE_FIST_DAL_QUOR, GetPCSpeaker()) >= 1)
		return FALSE;

	return TRUE;
}