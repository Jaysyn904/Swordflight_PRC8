#include "prc_class_const"

int StartingConditional()
{
	object oPC = GetPCSpeaker();
	
	int nDone = GetLocalInt(GetModule(),"STHIEFHUNT");
	
	int nClass = GetLevelByClass(CLASS_TYPE_BEGUILER,oPC)
				+GetLevelByClass(CLASS_TYPE_ROGUE,oPC)
				+GetLevelByClass(CLASS_TYPE_NINJA,oPC)
				+GetLevelByClass(CLASS_TYPE_SCOUT,oPC)
				+GetLevelByClass(CLASS_TYPE_FACTOTUM,oPC)
				+GetLevelByClass(CLASS_TYPE_PSYCHIC_ROGUE,oPC)
				+GetLevelByClass(CLASS_TYPE_ASSASSIN,oPC)
				+GetLevelByClass(CLASS_TYPE_ARCTRICK,oPC)
				+GetLevelByClass(CLASS_TYPE_NINJA_SPY,oPC)
				+GetLevelByClass(CLASS_TYPE_NIGHTSHADE,oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOW_SUN_NINJA,oPC)
				+GetLevelByClass(CLASS_TYPE_SLAYER_OF_DOMIEL,oPC)
				+GetLevelByClass(CLASS_TYPE_HANDOTWM,oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOW_THIEF_AMN,oPC);

	if (nDone > 0)
		return FALSE;

	if (nClass > 6)
		return TRUE;

	return FALSE;
}