//Check if PC receives spells or powers from a divine source (good version)

#include "prc_class_const"

int StartingConditional()
{
 object oPC=GetPCSpeaker();

	if(GetLevelByClass(CLASS_TYPE_ARCHIVIST,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_CLERIC,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_DRUID,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_FAVOURED_SOUL,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_HEALER,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_PALADIN,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_RANGER,oPC) >= 4)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_SHAMAN,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_SOHEI,oPC) >= 4)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_CONTEMPLATIVE,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_MYSTIC_THEURGE,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_HIEROPHANT,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_HEARTWARDER,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_SOLDIER_OF_LIGHT,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_SAPPHIRE_HIERARCH,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_SACREDPURIFIER,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_WARPRIEST,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_KNIGHT_CHALICE,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_HATHRAN,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_FISTRAZIEL,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_VASSAL,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_SACREDFIST,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_MIGHTY_CONTENDER_KORD,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_KNIGHT_MIDDLECIRCLE,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_COMBAT_MEDIC,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_OLLAM,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_HOSPITALER,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_MASTER_HARPER,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_ELDRITCH_DISCIPLE,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_RUBY_VINDICATOR,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_MORNINGLORD,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_SLAYER_OF_DOMIEL,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_PSYCHIC_THEURGE,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_SKULLCLAN_HUNTER,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_BRIMSTONE_SPEAKER,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_SWIFT_WING,oPC) >= 1)
		return TRUE;

 if (GetLevelByClass(CLASS_TYPE_DIVINE_CHAMPION,oPC) > 1)
  return TRUE;

 return FALSE;
}
