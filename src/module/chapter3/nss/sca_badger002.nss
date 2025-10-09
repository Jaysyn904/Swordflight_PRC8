#include "prc_class_const"

void main()
{
	object oPC=GetPCSpeaker();
	int nClass = GetLevelByClass(CLASS_TYPE_DRUID, oPC)
				+GetLevelByClass(CLASS_TYPE_RANGER, oPC)
				+GetLevelByClass(CLASS_TYPE_HEALER, oPC)
				+GetLevelByClass(CLASS_TYPE_FACTOTUM, oPC)
				+GetLevelByClass(CLASS_TYPE_SOULBORN, oPC)
				+GetLevelByClass(CLASS_TYPE_TOTEMIST, oPC)
				+GetLevelByClass(CLASS_TYPE_HEARTWARDER, oPC)
				+GetLevelByClass(CLASS_TYPE_BLIGHTER, oPC)
				+GetLevelByClass(CLASS_TYPE_JUDICATOR, oPC)
				+GetLevelByClass(CLASS_TYPE_HATHRAN, oPC)
				+GetLevelByClass(CLASS_TYPE_NENTYAR_HUNTER, oPC)
				+GetLevelByClass(CLASS_TYPE_SPINEMELD_WARRIOR, oPC)
				+GetLevelByClass(CLASS_TYPE_TOTEM_RAGER, oPC); 
 
 int nSkill=GetSkillRank(SKILL_ANIMAL_EMPATHY,oPC,TRUE)+GetSkillRank(SKILL_HEAL,oPC,TRUE);
 int nReward=75+nClass+nSkill;

 GiveXPToCreature(oPC,nReward);
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
}
