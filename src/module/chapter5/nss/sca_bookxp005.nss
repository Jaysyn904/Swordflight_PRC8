#include "prc_class_const"

void main()
{
	object oPC = GetPCSpeaker();
	int nLevel = GetHitDice(oPC);
	
	int nCastA = GetLevelByClass(CLASS_TYPE_PALEMASTER,oPC)
				+GetLevelByClass(CLASS_TYPE_TRUENECRO,oPC)
				+GetLevelByClass(CLASS_TYPE_ORCUS,oPC)
				+GetLevelByClass(CLASS_TYPE_MASTER_OF_SHROUDS,oPC)
				+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER,oPC)
				+GetLevelByClass(CLASS_TYPE_ANIMA_MAGE,oPC)
				+GetLevelByClass(CLASS_TYPE_BLIGHTER,oPC)
				+GetLevelByClass(CLASS_TYPE_NECROCARNATE,oPC);
	
	int nCastB = GetLevelByClass(CLASS_TYPE_WIZARD,oPC)
				+GetLevelByClass(CLASS_TYPE_WARLOCK,oPC);
	
	int nCastC = GetLevelByClass(CLASS_TYPE_BARD,oPC)
				+GetLevelByClass(CLASS_TYPE_SORCERER,oPC)
				+GetLevelByClass(CLASS_TYPE_CLERIC,oPC)
				+GetLevelByClass(CLASS_TYPE_ARCHIVIST,oPC)
				+GetLevelByClass(CLASS_TYPE_FAVOURED_SOUL,oPC)
				+GetLevelByClass(CLASS_TYPE_SHAMAN,oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOWCASTER,oPC)
				+GetLevelByClass(CLASS_TYPE_WARMAGE,oPC)
				+GetLevelByClass(CLASS_TYPE_BLACKGUARD,oPC);
	
	int nUmd = GetSkillRank(SKILL_USE_MAGIC_DEVICE,oPC,TRUE);
	int nSpcft = GetSkillRank(SKILL_SPELLCRAFT,oPC,TRUE);
	
	int nXP=(nCastA*1000)+(nCastB*800)+(nCastC*700)+(nUmd*25)+(nSpcft*25)+1000;
	int nReward = nXP/nLevel;
	int nAlign = GetAlignmentGoodEvil(oPC);
	int nShiftA = d3()+3;
	int nShiftB = d2()+2;


	GiveXPToCreature(oPC,nReward);
	SetLocalInt(OBJECT_SELF,"PCTALK",1);
	SetLocalInt(GetModule(),"UNDEADBOOST",1);

	if (nAlign==ALIGNMENT_GOOD)
	{
	AdjustAlignment(oPC,ALIGNMENT_EVIL,nShiftA);
	SetCustomToken(301,IntToString(nShiftA));
	}

	else if (nAlign==ALIGNMENT_NEUTRAL)
	{
	AdjustAlignment(oPC,ALIGNMENT_EVIL,nShiftB);
	SetCustomToken(301,IntToString(nShiftB));
	}

	else
	{
	AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
	SetCustomToken(301,IntToString(1));
	}

	SetTime(GetTimeHour()+2,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
}