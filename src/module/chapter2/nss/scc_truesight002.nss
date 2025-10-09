
#include "prc_class_const"

int StartingConditional()
{
	object oPC = GetPCSpeaker();
	object oScroll = GetItemPossessedBy(oPC,"NW_IT_SPARSCR606");
	object oGem = GetItemPossessedBy(oPC,"trueseegem001");
	
	int nUmdA 	= GetSkillRank(SKILL_USE_MAGIC_DEVICE, oPC, TRUE);
	int nUmdB 	= GetSkillRank(SKILL_USE_MAGIC_DEVICE, oPC);
	int nClass 	= GetLevelByClass(CLASS_TYPE_CLERIC, oPC) 	
				+ GetLevelByClass(CLASS_TYPE_ARCHIVIST, oPC)
				+ GetLevelByClass(CLASS_TYPE_FAVOURED_SOUL, oPC)
				+ GetLevelByClass(CLASS_TYPE_HEALER, oPC)
				+ GetLevelByClass(CLASS_TYPE_BEGUILER, oPC)
				+ GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER, oPC)
				+ GetLevelByClass(CLASS_TYPE_SORCERER, oPC)
				+ GetLevelByClass(CLASS_TYPE_SUBLIME_CHORD, oPC)
				+ GetLevelByClass(CLASS_TYPE_WARMAGE, oPC)
				+ GetLevelByClass(CLASS_TYPE_WIZARD, oPC)
				+ GetLevelByClass(CLASS_TYPE_BLIGHTER, oPC)
				+ GetLevelByClass(CLASS_TYPE_DRUID, oPC)
				+ GetLevelByClass(CLASS_TYPE_OCULAR, oPC)
				+ GetLevelByClass(CLASS_TYPE_SHAMAN, oPC)
				+ GetLevelByClass(CLASS_TYPE_SHADOWCASTER, oPC)
				+ GetLevelByClass(CLASS_TYPE_UR_PRIEST, oPC)
				+ GetLevelByClass(CLASS_TYPE_WARLOCK, oPC);		

	if (GetHasSpell(SPELL_TRUE_SEEING,oPC))
		return TRUE;

	if (GetIsObjectValid(oGem))
		return TRUE;

	if (nClass > 0 && GetIsObjectValid(oScroll))
		return TRUE;

	if (GetLevelByClass(CLASS_TYPE_BARD, oPC) > 0 && nUmdA > 0 && GetIsObjectValid(oScroll))
		return TRUE;
	
	if (GetLevelByClass(CLASS_TYPE_FACTOTUM, oPC) > 0 && nUmdA > 0 && GetIsObjectValid(oScroll))
		return TRUE;

	if (nUmdA > 0 && nUmdB >= 20 && GetIsObjectValid(oScroll))
		return TRUE;

	return FALSE;
}