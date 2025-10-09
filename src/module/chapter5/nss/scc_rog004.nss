//Check if PC is a rogue or class with some Rogue-like skills

#include "prc_class_const"

int StartingConditional()
{
	object oPC = GetPCSpeaker();
	
	if (GetLevelByClass(CLASS_TYPE_ROGUE, oPC)	
		+GetLevelByClass(CLASS_TYPE_ASSASSIN, oPC)
		+GetLevelByClass(CLASS_TYPE_BEGUILER,oPC)
		+GetLevelByClass(CLASS_TYPE_NINJA,oPC)
		+GetLevelByClass(CLASS_TYPE_SCOUT,oPC)
		+GetLevelByClass(CLASS_TYPE_FACTOTUM,oPC)>= 1)
		return TRUE;

	if (GetLevelByClass(CLASS_TYPE_SHADOWDANCER, oPC)
		+GetLevelByClass(CLASS_TYPE_ARCTRICK, oPC)
		+GetLevelByClass(CLASS_TYPE_BARD, oPC)
		+GetLevelByClass(CLASS_TYPE_RANGER, oPC)
		+GetLevelByClass(CLASS_TYPE_HARPER, oPC)
		+GetLevelByClass(CLASS_TYPE_NINJA_SPY, oPC)
		+GetLevelByClass(CLASS_TYPE_NIGHTSHADE, oPC)
		+GetLevelByClass(CLASS_TYPE_SHADOWBLADE, oPC)
		+GetLevelByClass(CLASS_TYPE_BFZ, oPC)
		+GetLevelByClass(CLASS_TYPE_GHOST_FACED_KILLER, oPC)
		+GetLevelByClass(CLASS_TYPE_SHADOW_SUN_NINJA, oPC)
		+GetLevelByClass(CLASS_TYPE_SHADOWMIND, oPC)
		+GetLevelByClass(CLASS_TYPE_SLAYER_OF_DOMIEL, oPC)
		+GetLevelByClass(CLASS_TYPE_HANDOTWM, oPC)
		+GetLevelByClass(CLASS_TYPE_SHADOW_THIEF_AMN, oPC)
		+GetLevelByClass(CLASS_TYPE_SHADOWBANE_INQUISITOR, oPC)
		+GetLevelByClass(CLASS_TYPE_SHADOWBANE_STALKER, oPC)			
		+GetLevelByClass(CLASS_TYPE_UNSEEN_SEER, oPC)
		+GetLevelByClass(CLASS_TYPE_SHADOWLORD, oPC)
		+GetLevelByClass(CLASS_TYPE_SHADOWSMITH, oPC) >= 1)
	return TRUE;

	return FALSE;
}
