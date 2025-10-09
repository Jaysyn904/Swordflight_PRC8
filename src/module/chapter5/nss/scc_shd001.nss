//Check if PC is a Shadowy class.

#include "prc_class_const"

int StartingConditional()
{
 	object oPC = GetPCSpeaker();
	
	int iShd = (GetLevelByClass(CLASS_TYPE_SHADOWDANCER,oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOW_ADEPT,oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOWLORD,oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOWSMITH,oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOWBANE_INQUISITOR,oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOWBANE_STALKER,oPC)
				+GetLevelByClass(CLASS_TYPE_UMBRAL_DISCIPLE,oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOWLORD,oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOWCASTER,oPC)
				+GetLevelByClass(CLASS_TYPE_CHILD_OF_NIGHT,oPC)
				+GetLevelByClass(CLASS_TYPE_MASTER_OF_SHADOW,oPC)
				+GetLevelByClass(CLASS_TYPE_NOCTUMANCER,oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOWBLADE,oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOWMIND,oPC)
				+GetLevelByClass(CLASS_TYPE_CRINTI_SHADOW_MARAUDER,oPC)); 
 
	if (iShd >= 1)
		return TRUE;

	return FALSE;
}