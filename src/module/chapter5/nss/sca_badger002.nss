#include "prc_class_const"

void main()
{
	object oPC=GetPCSpeaker();
	
	int nClass = GetLevelByClass(CLASS_TYPE_DRUID,oPC)
				+GetLevelByClass(CLASS_TYPE_RANGER,oPC)
				+GetLevelByClass(CLASS_TYPE_SHAMAN,oPC)
				+GetLevelByClass(CLASS_TYPE_TOTEMIST,oPC);
	
	int nSkill=GetSkillRank(SKILL_ANIMAL_EMPATHY,oPC,TRUE)+GetSkillRank(SKILL_HEAL,oPC,TRUE);
	
	int nReward=75+nClass+nSkill;

	GiveXPToCreature(oPC,nReward);
	SetLocalInt(OBJECT_SELF,"PCTALK",3);
}