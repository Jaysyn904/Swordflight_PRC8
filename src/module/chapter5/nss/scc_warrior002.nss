//Checks to see if PC belongs to a Warrior Class that is part of a larger order.

#include "prc_class_const"

int StartingConditional()
{
	object oPC=GetPCSpeaker();

	if (GetLevelByClass(CLASS_TYPE_PURPLE_DRAGON_KNIGHT,oPC)
		+GetLevelByClass(CLASS_TYPE_DWARVEN_DEFENDER,oPC)
		+GetLevelByClass(CLASS_TYPE_DIVINE_CHAMPION,oPC)
		+GetLevelByClass(CLASS_TYPE_PALADIN,oPC)
		+GetLevelByClass(CLASS_TYPE_HOSPITALER,oPC)
		+GetLevelByClass(CLASS_TYPE_TEMPUS,oPC)
		+GetLevelByClass(CLASS_TYPE_BFZ,oPC)
		+GetLevelByClass(CLASS_TYPE_HEXTOR,oPC)
		+GetLevelByClass(CLASS_TYPE_KNIGHT_CHALICE,oPC)
		+GetLevelByClass(CLASS_TYPE_KNIGHT_MIDDLECIRCLE,oPC)
		+GetLevelByClass(CLASS_TYPE_SAPPHIRE_HIERARCH,oPC)
		+GetLevelByClass(CLASS_TYPE_SERENE_GUARDIAN,oPC)
		+GetLevelByClass(CLASS_TYPE_SHINING_BLADE,oPC)
		+GetLevelByClass(CLASS_TYPE_SLAYER_OF_DOMIEL,oPC)
		+GetLevelByClass(CLASS_TYPE_TALON_OF_TIAMAT,oPC)
		+GetLevelByClass(CLASS_TYPE_VASSAL,oPC) >= 1)
		return TRUE;

	return FALSE;
}