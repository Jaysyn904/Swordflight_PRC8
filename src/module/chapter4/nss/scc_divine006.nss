//Check if PC is a priest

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
	if(GetLevelByClass(CLASS_TYPE_SHAMAN,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_CONTEMPLATIVE,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_MYSTIC_THEURGE,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_HIEROPHANT,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_STORMLORD,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_HEARTWARDER,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_TEMPUS,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_UR_PRIEST,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_WARPRIEST,oPC) >= 1)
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
	if(GetLevelByClass(CLASS_TYPE_BLIGHTLORD,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_ORCUS,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_COMBAT_MEDIC,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_OLLAM,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_HOSPITALER,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_MASTER_OF_SHROUDS,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_PRC_EYE_OF_GRUUMSH,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_ELDRITCH_DISCIPLE,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_MORNINGLORD,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_PSYCHIC_THEURGE,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_BRIMSTONE_SPEAKER,oPC) >= 1)
		return TRUE;
	if(GetLevelByClass(CLASS_TYPE_SWIFT_WING,oPC) >= 1)
		return TRUE;

 return FALSE;
}
