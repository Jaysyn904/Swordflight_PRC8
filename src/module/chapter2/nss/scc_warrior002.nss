//Returns true if at least 50% of a player's levels are levels of fighter or a combat oriented prestige class.

#include "prc_class_const"

float GetWarriorPercent(object oWarrior)
 {
	int nLevel		= GetHitDice(oWarrior);
	
	int nWarrior	= GetLevelByClass(CLASS_TYPE_FIGHTER, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_CW_SAMURAI, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_KNIGHT, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_MARSHAL, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_SAMURAI, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_SOULKNIFE, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_SOULBORN, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_SCOUT, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_INCARNATE, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_HEXBLADE, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_DUSKBLADE, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_PSYWAR, oWarrior)				
					+ GetLevelByClass(CLASS_TYPE_SWASHBUCKLER, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_BLACKGUARD, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_WARBLADE, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_MONK, oWarrior)				
					+ GetLevelByClass(CLASS_TYPE_BARBARIAN, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_PALADIN, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_RANGER, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_CRUSADER, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_SWORDSAGE, oWarrior)					
					+ GetLevelByClass(CLASS_TYPE_ARCANE_ARCHER, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_BATTLERAGER, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_BATTLESMITH, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_COC, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_DISPATER, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_DIVINECHAMPION, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_DUELIST, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_DWARVENDEFENDER, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_ETERNAL_BLADE, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_FOE_HUNTER, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_GHOST_FACED_KILLER, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_HALFLING_WARSLINGER, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_HEXTOR, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_IAIJUTSU_MASTER, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_INCARNUM_BLADE, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_JUDICATOR, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_LASHER, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_LEGENDARY_DREADNOUGHT, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_MASTER_OF_NINE, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_ORC_WARLORD, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_PURPLE_DRAGON_KNIGHT, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_PYROKINETICIST, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_RAVAGER, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_REAPING_MAULER, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_SANCTIFIED_MIND, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_SERENE_GUARDIAN, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_SHINING_BLADE, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_SHOU, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_SPINEMELD_WARRIOR, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_TEMPEST, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_THAYAN_KNIGHT, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_WARCHIEF, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_WARFORGED_JUGGERNAUT, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_WARMIND, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_WEAPON_MASTER, oWarrior)
					+ GetLevelByClass(CLASS_TYPE_WEREWOLF, oWarrior);
							   
	float fLevel=IntToFloat(nLevel);
	float fWarrior=IntToFloat(nWarrior);
	float fPercent=fWarrior/fLevel;

	return fPercent;
 }

int StartingConditional()
{
	object oPC=GetPCSpeaker();
	float fWarrior=GetWarriorPercent(oPC);

	if (fWarrior >= 0.50)
		return TRUE;

	return FALSE;
}