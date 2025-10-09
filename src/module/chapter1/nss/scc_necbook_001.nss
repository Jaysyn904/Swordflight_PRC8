//Checks if PC is an arcance spellcaster and possesses the Necromantic Manual

#include "prc_class_const"

int StartingConditional()
{
	object oPC=GetPCSpeaker();

	if(GetLevelByClass(CLASS_TYPE_BARD, oPC)+
		GetLevelByClass(CLASS_TYPE_SORCERER, oPC)+
		GetLevelByClass(CLASS_TYPE_BEGUILER, oPC)+
		GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER, oPC)+
		GetLevelByClass(CLASS_TYPE_DUSKBLADE, oPC)+
		GetLevelByClass(CLASS_TYPE_HEXBLADE, oPC)+
		GetLevelByClass(CLASS_TYPE_WARLOCK, oPC)+
		GetLevelByClass(CLASS_TYPE_WARMAGE, oPC)+
		GetLevelByClass(CLASS_TYPE_WIZARD, oPC) < 1)
			return FALSE;

	if(GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(), "necbook001")))
		return TRUE;

	return FALSE;
}