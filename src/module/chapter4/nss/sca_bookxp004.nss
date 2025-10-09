#include "prc_class_const"

void main()
{
	object oPC = GetPCSpeaker();
	int nLevel = GetHitDice(oPC);
	
	int nNatA = GetLevelByClass(CLASS_TYPE_DRUID,oPC)
				+GetLevelByClass(CLASS_TYPE_RANGER,oPC)
				+GetLevelByClass(CLASS_TYPE_SHAMAN,oPC)
				+GetLevelByClass(CLASS_TYPE_TOTEMIST,oPC)
				+GetLevelByClass(CLASS_TYPE_HATHRAN,oPC)
				+GetLevelByClass(CLASS_TYPE_JUSTICEWW,oPC);
				
	int nNatB = GetLevelByClass(CLASS_TYPE_BARBARIAN,oPC);
				+GetLevelByClass(CLASS_TYPE_TOTEM_RAGER,oPC)
				+GetLevelByClass(CLASS_TYPE_STORMLORD,oPC)
				+GetLevelByClass(CLASS_TYPE_PNP_SHIFTER,oPC)
				+GetLevelByClass(CLASS_TYPE_SHIFTER,oPC)
				+GetLevelByClass(CLASS_TYPE_BLACK_BLOOD_CULTIST,oPC)
				+GetLevelByClass(CLASS_TYPE_PNP_SHIFTER,oPC)					
				+GetLevelByClass(CLASS_TYPE_WEREWOLF,oPC)
				+GetLevelByClass(CLASS_TYPE_DEEPSTONE_SENTINEL,oPC)
				+GetLevelByClass(CLASS_TYPE_BLOODCLAW_MASTER,oPC)
				+GetLevelByClass(CLASS_TYPE_NENTYAR_HUNTER,oPC);	
	
	int nSkillA = GetSkillRank(SKILL_ANIMAL_EMPATHY,oPC,TRUE);
	int nSkillB = GetSkillRank(SKILL_SPELLCRAFT,oPC,TRUE);
	
	int nXP=(nNatA*1200)+(nNatB*400)+(nSkillA*50)+(nSkillB*10)+1000;
	int nReward = nXP/nLevel;

	GiveXPToCreature(oPC,nReward);
	SetLocalInt(OBJECT_SELF,"PCTALK",2);
	SetTime(GetTimeHour()+1,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
}