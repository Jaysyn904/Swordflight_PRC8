#include "prc_class_const"

int StartingConditional()
{
	object oPC = GetPCSpeaker();
	float fShd = IntToFloat(GetLevelByClass(CLASS_TYPE_SHADOWDANCER,oPC)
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
				
	float fAsn = IntToFloat(GetLevelByClass(CLASS_TYPE_ASSASSIN,oPC)
							+GetLevelByClass(CLASS_TYPE_GHOST_FACED_KILLER,oPC)
							+GetLevelByClass(CLASS_TYPE_NINJA_SPY,oPC));

	float fDark=(fShd*1.5)+fAsn;
	float fCheck = fDark+d10();

	if (fCheck > 10.0)
	return TRUE;

	return FALSE;
}
