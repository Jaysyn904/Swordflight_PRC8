#include "prc_class_const"

int StartingConditional()
{
	object oPC = GetPCSpeaker();
	
	int nCast = GetLevelByClass(CLASS_TYPE_SORCERER,oPC)
				+GetLevelByClass(CLASS_TYPE_WIZARD,oPC)
				+GetLevelByClass(CLASS_TYPE_BARD,oPC)
				+GetLevelByClass(CLASS_TYPE_CLERIC,oPC)
				+GetLevelByClass(CLASS_TYPE_DRUID,oPC)
				+GetLevelByClass(CLASS_TYPE_HARPER,oPC)
				+GetLevelByClass(CLASS_TYPE_ASSASSIN,oPC)
				+GetLevelByClass(CLASS_TYPE_BLACKGUARD,oPC)
				+GetLevelByClass(CLASS_TYPE_UR_PRIEST,oPC)
				+GetLevelByClass(CLASS_TYPE_OCULAR,oPC)
				+GetLevelByClass(CLASS_TYPE_HEXBLADE,oPC)
				+GetLevelByClass(CLASS_TYPE_DUSKBLADE,oPC)
				+GetLevelByClass(CLASS_TYPE_HEALER,oPC)
				+GetLevelByClass(CLASS_TYPE_CELEBRANT_SHARESS,oPC)
				+GetLevelByClass(CLASS_TYPE_CULTIST_SHATTERED_PEAK,oPC)
				+GetLevelByClass(CLASS_TYPE_BEGUILER,oPC)
				+GetLevelByClass(CLASS_TYPE_KNIGHT_CHALICE,oPC)
				+GetLevelByClass(CLASS_TYPE_VASSAL,oPC)
				+GetLevelByClass(CLASS_TYPE_SUBLIME_CHORD,oPC)
				+GetLevelByClass(CLASS_TYPE_KNIGHT_WEAVE,oPC)
				+GetLevelByClass(CLASS_TYPE_SOLDIER_OF_LIGHT,oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOWLORD,oPC)
				+GetLevelByClass(CLASS_TYPE_JUSTICEWW,oPC)
				+GetLevelByClass(CLASS_TYPE_KNIGHT_MIDDLECIRCLE,oPC)
				+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER,oPC)
				+GetLevelByClass(CLASS_TYPE_ARCHIVIST,oPC)
				+GetLevelByClass(CLASS_TYPE_SHAMAN,oPC)
				+GetLevelByClass(CLASS_TYPE_SLAYER_OF_DOMIEL,oPC)
				+GetLevelByClass(CLASS_TYPE_SUEL_ARCHANAMACH,oPC)
				+GetLevelByClass(CLASS_TYPE_FAVOURED_SOUL,oPC)
				+GetLevelByClass(CLASS_TYPE_SOHEI,oPC)
				+GetLevelByClass(CLASS_TYPE_WARMAGE,oPC)
				+GetLevelByClass(CLASS_TYPE_NENTYAR_HUNTER,oPC)
				+GetLevelByClass(CLASS_TYPE_BLIGHTER,oPC);

	int nPal = GetLevelByClass(CLASS_TYPE_PALADIN,oPC);
	int nRng = GetLevelByClass(CLASS_TYPE_RANGER,oPC);

	if (nCast >= 1)
	return TRUE;

	if (nPal >= 4)
	return TRUE;

	if (nRng >= 4)
	return TRUE;

	return FALSE;
}