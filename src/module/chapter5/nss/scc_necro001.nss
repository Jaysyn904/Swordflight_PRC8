#include "prc_class_const"

int StartingConditional()
{
	object oPC = GetPCSpeaker();
	
	int nClass = GetLevelByClass(CLASS_TYPE_PALEMASTER,oPC)
				+GetLevelByClass(CLASS_TYPE_TRUENECRO,oPC)
				+GetLevelByClass(CLASS_TYPE_ORCUS,oPC)
				+GetLevelByClass(CLASS_TYPE_MASTER_OF_SHROUDS,oPC)
				+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER,oPC)
				+GetLevelByClass(CLASS_TYPE_ANIMA_MAGE,oPC)
				+GetLevelByClass(CLASS_TYPE_BLIGHTER,oPC)
				+GetLevelByClass(CLASS_TYPE_NECROCARNATE,oPC)
				+GetLevelByClass(CLASS_TYPE_WIZARD,oPC)
				+GetLevelByClass(CLASS_TYPE_WARLOCK,oPC)
				+GetLevelByClass(CLASS_TYPE_BARD,oPC)
				+GetLevelByClass(CLASS_TYPE_SORCERER,oPC)
				+GetLevelByClass(CLASS_TYPE_CLERIC,oPC)
				+GetLevelByClass(CLASS_TYPE_ARCHIVIST,oPC)
				+GetLevelByClass(CLASS_TYPE_FAVOURED_SOUL,oPC)
				+GetLevelByClass(CLASS_TYPE_SHAMAN,oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOWCASTER,oPC)
				+GetLevelByClass(CLASS_TYPE_WARMAGE,oPC)
				+GetLevelByClass(CLASS_TYPE_BLACKGUARD,oPC);

	if (nClass > 1)
		return TRUE;

	return FALSE;
}


