#include "prc_class_const"

void main()
{
 object oPC=GetPCSpeaker();
 int nLevel=GetHitDice(oPC);
 
	int nArcA = GetLevelByClass(CLASS_TYPE_WIZARD,oPC)
				+GetLevelByClass(CLASS_TYPE_PALEMASTER,oPC);
				
	int nArcB = GetLevelByClass(CLASS_TYPE_BARD,oPC)
				+GetLevelByClass(CLASS_TYPE_SORCERER,oPC)			
				+GetLevelByClass(CLASS_TYPE_BARD, oPC)
				+GetLevelByClass(CLASS_TYPE_SORCERER, oPC)	 
				+GetLevelByClass(CLASS_TYPE_BEGUILER, oPC)
				+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER, oPC)
				+GetLevelByClass(CLASS_TYPE_DUSKBLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_HEXBLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_WARMAGE, oPC)
				+GetLevelByClass(CLASS_TYPE_WARLOCK, oPC)
				+GetLevelByClass(CLASS_TYPE_DRAGONFIRE_ADEPT, oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOWCASTER, oPC);
					
 int nUmd=GetSkillRank(SKILL_USE_MAGIC_DEVICE,oPC,TRUE);
 int nSpcft=GetSkillRank(SKILL_SPELLCRAFT,oPC,TRUE);
 int nXP=(nArcA*700)+(nArcB*600)+(nUmd*25)+(nSpcft*25)+4000;
 int nReward=nXP/nLevel;

 GiveXPToCreature(oPC,nReward);
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
 SetTime(GetTimeHour()+2,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
}
