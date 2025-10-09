//Check if player is a warrior, monks not included.
//also uses random factor

#include "prc_class_const"


int StartingConditional()
{
	object oPC = GetPCSpeaker();
	int nDr = d6(1);

	if (nDr > 1)
		return FALSE;

	int nClass =	GetLevelByClass(CLASS_TYPE_FIGHTER,oPC)
					+GetLevelByClass(CLASS_TYPE_DIVINE_CHAMPION,oPC)
					+GetLevelByClass(CLASS_TYPE_DWARVEN_DEFENDER,oPC)
					+GetLevelByClass(CLASS_TYPE_WEAPON_MASTER,oPC)
					+GetLevelByClass(CLASS_TYPE_PURPLE_DRAGON_KNIGHT,oPC)  
					+GetLevelByClass(CLASS_TYPE_KNIGHT_SACRED_SEAL, oPC)
					+GetLevelByClass(CLASS_TYPE_SERENE_GUARDIAN, oPC)
					+GetLevelByClass(CLASS_TYPE_SAMURAI, oPC)
					+GetLevelByClass(CLASS_TYPE_MARSHAL, oPC)
					+GetLevelByClass(CLASS_TYPE_SWASHBUCKLER, oPC)
					+GetLevelByClass(CLASS_TYPE_FORSAKER, oPC)
					+GetLevelByClass(CLASS_TYPE_DUELIST, oPC)
					+GetLevelByClass(CLASS_TYPE_RED_AVENGER, oPC)
					+GetLevelByClass(CLASS_TYPE_COC, oPC)
					+GetLevelByClass(CLASS_TYPE_JUDICATOR, oPC)
					+GetLevelByClass(CLASS_TYPE_SPINEMELD_WARRIOR, oPC)
					+GetLevelByClass(CLASS_TYPE_LEGENDARY_DREADNOUGHT, oPC)
					+GetLevelByClass(CLASS_TYPE_IAIJUTSU_MASTER, oPC)
					+GetLevelByClass(CLASS_TYPE_CW_SAMURAI, oPC)
					+GetLevelByClass(CLASS_TYPE_RAVAGER, oPC)
					+GetLevelByClass(CLASS_TYPE_SHADOWBLADE, oPC)
					+GetLevelByClass(CLASS_TYPE_SOULKNIFE, oPC)
					+GetLevelByClass(CLASS_TYPE_THAYAN_KNIGHT, oPC)
					+GetLevelByClass(CLASS_TYPE_INCANDESCENT_CHAMPION, oPC)
					+GetLevelByClass(CLASS_TYPE_SHOU, oPC)
					+GetLevelByClass(CLASS_TYPE_SHINING_BLADE, oPC)
					+GetLevelByClass(CLASS_TYPE_TEMPEST, oPC)
					+GetLevelByClass(CLASS_TYPE_ORC_WARLORD, oPC)
					+GetLevelByClass(CLASS_TYPE_GHOST_FACED_KILLER, oPC)
					+GetLevelByClass(CLASS_TYPE_MASTER_OF_NINE, oPC)
					+GetLevelByClass(CLASS_TYPE_ETERNAL_BLADE, oPC)
					+GetLevelByClass(CLASS_TYPE_INCARNUM_BLADE, oPC)
					+GetLevelByClass(CLASS_TYPE_WARCHIEF, oPC)
					+GetLevelByClass(CLASS_TYPE_CRUSADER, oPC)
					+GetLevelByClass(CLASS_TYPE_WARBLADE, oPC)
					+GetLevelByClass(CLASS_TYPE_KNIGHT, oPC)
					+GetLevelByClass(CLASS_TYPE_BATTLESMITH, oPC);
					
	if (nClass >= 1)
		return TRUE;

	return FALSE;
}