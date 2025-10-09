#include "prc_class_const"

void main()
{
 object oPC=GetPCSpeaker();
	int nWiz = GetLevelByClass(CLASS_TYPE_WIZARD, oPC);
 
	int nArc = GetLevelByClass(CLASS_TYPE_BARD, oPC)
				+GetLevelByClass(CLASS_TYPE_SORCERER, oPC)	 
				+GetLevelByClass(CLASS_TYPE_BEGUILER, oPC)
				+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER, oPC)
				+GetLevelByClass(CLASS_TYPE_DUSKBLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_HEXBLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_WARMAGE, oPC)
				+GetLevelByClass(CLASS_TYPE_WARLOCK, oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOWCASTER, oPC);
				
	int nDiv = GetLevelByClass(CLASS_TYPE_CLERIC,oPC)
				+GetLevelByClass(CLASS_TYPE_DRUID,oPC) 
				+GetLevelByClass(CLASS_TYPE_ARCHIVIST, oPC)
				+GetLevelByClass(CLASS_TYPE_FAVOURED_SOUL, oPC)
				+GetLevelByClass(CLASS_TYPE_HEALER, oPC)
				+GetLevelByClass(CLASS_TYPE_SHAMAN, oPC); 
 
 int nSkill=GetSkillRank(SKILL_USE_MAGIC_DEVICE,oPC,TRUE)+GetSkillRank(SKILL_SPELLCRAFT,oPC,TRUE);
 
 int nReward=75+(nWiz*10)+(nArc*8)+(nDiv*6)+(nSkill*4);

 GiveXPToCreature(oPC,nReward);
}
