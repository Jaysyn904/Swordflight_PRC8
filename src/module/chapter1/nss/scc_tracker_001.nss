//See if PC belongs to a class with some skill at Tracking:
//Ranger, Druid, or Barbarian, etc

#include "prc_class_const"

int StartingConditional()
{
	object oPC=GetPCSpeaker();
	
	int nClassBonus = GetLevelByClass(CLASS_TYPE_BARBARIAN, oPC)
					+GetLevelByClass(CLASS_TYPE_DRUID, oPC)
					+GetLevelByClass(CLASS_TYPE_RANGER, oPC)
					+GetLevelByClass(CLASS_TYPE_JUSTICEWW, oPC)
					+GetLevelByClass(CLASS_TYPE_WEREWOLF, oPC)
					+GetLevelByClass(CLASS_TYPE_HATHRAN, oPC)
					+GetLevelByClass(CLASS_TYPE_TOTEMIST, oPC)
					+GetLevelByClass(CLASS_TYPE_NENTYAR_HUNTER, oPC)
					+GetLevelByClass(CLASS_TYPE_SHIFTER, oPC)
					+GetLevelByClass(CLASS_TYPE_PNP_SHIFTER, oPC)
					+GetLevelByClass(CLASS_TYPE_DEEPSTONE_SENTINEL, oPC)
					+GetLevelByClass(CLASS_TYPE_TOTEM_RAGER, oPC)
					+GetLevelByClass(CLASS_TYPE_SHAMAN, oPC)
					+GetLevelByClass(CLASS_TYPE_BLOODCLAW_MASTER, oPC)
					+GetLevelByClass(CLASS_TYPE_BLACK_BLOOD_CULTIST, oPC);


	if (nClassBonus >= 1)
		return TRUE;

	return FALSE;
}