#include "prc_class_const"

void main()
{
	object oPC=GetPCSpeaker();
	
	int nLevel=GetHitDice(oPC);
	
	int nRng = GetLevelByClass(CLASS_TYPE_RANGER,oPC) -4
				+GetLevelByClass(CLASS_TYPE_TOTEM_RAGER, oPC)
				+GetLevelByClass(CLASS_TYPE_STORMLORD, oPC)
				+GetLevelByClass(CLASS_TYPE_PNP_SHIFTER, oPC)
				+GetLevelByClass(CLASS_TYPE_SHIFTER, oPC)
				+GetLevelByClass(CLASS_TYPE_BLACK_BLOOD_CULTIST, oPC)
				+GetLevelByClass(CLASS_TYPE_JUSTICEWW, oPC)
				+GetLevelByClass(CLASS_TYPE_WEREWOLF, oPC)
				+GetLevelByClass(CLASS_TYPE_BLOODCLAW_MASTER, oPC)
				+GetLevelByClass(CLASS_TYPE_NENTYAR_HUNTER, oPC);
				
	int nBlk = GetLevelByClass(CLASS_TYPE_BLACKGUARD, oPC)
				+GetLevelByClass(CLASS_TYPE_UR_PRIEST, oPC)
				+GetLevelByClass(CLASS_TYPE_OCULAR, oPC)
				+GetLevelByClass(CLASS_TYPE_BLIGHTER, oPC)
				+GetLevelByClass(CLASS_TYPE_PRC_EYE_OF_GRUUMSH, oPC)
				+GetLevelByClass(CLASS_TYPE_MASTER_OF_SHROUDS, oPC)
				+GetLevelByClass(CLASS_TYPE_ORCUS, oPC)
				+GetLevelByClass(CLASS_TYPE_BFZ, oPC)
				+GetLevelByClass(CLASS_TYPE_BLIGHTLORD, oPC);
				
	int nCot = GetLevelByClass(CLASS_TYPE_DIVINE_CHAMPION,oPC);

 if (nRng < 0)
  nRng=0;

	int nDivA = GetLevelByClass(CLASS_TYPE_CLERIC,oPC)
				+GetLevelByClass(CLASS_TYPE_DRUID,oPC)
				+GetLevelByClass(CLASS_TYPE_ARCHIVIST, oPC)
				+GetLevelByClass(CLASS_TYPE_FAVOURED_SOUL, oPC)
				+GetLevelByClass(CLASS_TYPE_HEALER, oPC)
				+GetLevelByClass(CLASS_TYPE_SHAMAN, oPC);


	int nDivB = GetLevelByClass(CLASS_TYPE_PALADIN,oPC) 
				+GetLevelByClass(CLASS_TYPE_SOHEI, oPC)
				+nRng;
 
 int nUmd = GetSkillRank(SKILL_USE_MAGIC_DEVICE,oPC,TRUE);
 int nSpcft = GetSkillRank(SKILL_SPELLCRAFT,oPC,TRUE);
 int nXP = (nDivA*800)+(nDivB*600)+(nCot*500)+(nBlk*500)+(nUmd*5)+(nSpcft*10)+1000;
 int nReward=nXP/nLevel;

 GiveXPToCreature(oPC,nReward);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 SetTime(GetTimeHour()+1,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
}
