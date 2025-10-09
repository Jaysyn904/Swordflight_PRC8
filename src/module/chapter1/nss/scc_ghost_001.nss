#include "prc_class_const"

int StartingConditional()
{
	object oPC=GetPCSpeaker();

	int nArc = GetLevelByClass(CLASS_TYPE_WIZARD, oPC)
				+GetLevelByClass(CLASS_TYPE_BARD, oPC)
				+GetLevelByClass(CLASS_TYPE_SORCERER, oPC)
				+GetLevelByClass(CLASS_TYPE_BEGUILER, oPC)
				+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER, oPC)
				+GetLevelByClass(CLASS_TYPE_DUSKBLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_HEXBLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_WARLOCK, oPC)
				+GetLevelByClass(CLASS_TYPE_WARMAGE, oPC);

	int nDiv = GetLevelByClass(CLASS_TYPE_ARCHIVIST, oPC)
				+GetLevelByClass(CLASS_TYPE_CLERIC, oPC)
				+GetLevelByClass(CLASS_TYPE_FAVOURED_SOUL, oPC)
				+GetLevelByClass(CLASS_TYPE_HEALER, oPC)
				+GetLevelByClass(CLASS_TYPE_PALADIN, oPC)
				+GetLevelByClass(CLASS_TYPE_SOHEI, oPC);

	if (nDiv >= 1)
		return TRUE;

	if (nArc >=1 && GetIsObjectValid(GetItemPossessedBy(oPC, "necbook001")))
		return TRUE;

	return FALSE;
	
}