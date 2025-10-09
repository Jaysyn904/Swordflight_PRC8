#include "prc_class_const"
#include "prc_feat_const"

void main()
{
	object oPC = GetPCSpeaker();
	
	int nLevel = GetHitDice(oPC);
	
	int nClass = GetLevelByClass(CLASS_TYPE_PALEMASTER,oPC)
				+GetLevelByClass(CLASS_TYPE_TRUENECRO,oPC)
				+GetLevelByClass(CLASS_TYPE_ORCUS,oPC)
				+GetLevelByClass(CLASS_TYPE_MASTER_OF_SHROUDS,oPC)
				+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER,oPC)
				+GetLevelByClass(CLASS_TYPE_ANIMA_MAGE,oPC)
				+GetLevelByClass(CLASS_TYPE_BLIGHTER,oPC)
				+GetLevelByClass(CLASS_TYPE_NECROCARNATE,oPC);
	
	int nClassB = GetLevelByClass(CLASS_TYPE_WIZARD,oPC)
					+GetLevelByClass(CLASS_TYPE_WARLOCK,oPC);
	
	int nClassC = GetLevelByClass(CLASS_TYPE_SHADOWCASTER,oPC)
					+GetLevelByClass(CLASS_TYPE_SORCERER,oPC)
					+GetLevelByClass(CLASS_TYPE_DUSKBLADE,oPC)
					+GetLevelByClass(CLASS_TYPE_HEXBLADE,oPC)
					+GetLevelByClass(CLASS_TYPE_WARMAGE,oPC);
	
	int nClassD = GetLevelByClass(CLASS_TYPE_BARD,oPC)
					+GetLevelByClass(CLASS_TYPE_DRAGONFIRE_ADEPT,oPC)
					+GetLevelByClass(CLASS_TYPE_BEGUILER,oPC);
	
	int nXPA = 140*nClass;
	int nXPB = (4000/nLevel)+d10(5);
	int nXPC = (nClassB*25)+(nClassC*20)+(nClassD*15);
	int nXPD = 1;

	if (GetHasFeat(FEAT_EPIC_WILD_SHAPE_UNDEAD,oPC))
	nXPD += 400;

	if (GetHasFeat(FEAT_REQUIEM,oPC))
	nXPD += 400;

	if (GetHasFeat(FEAT_CORPSECRAFTER,oPC))
	nXPD += 400;

	int nReward = nXPA+nXPB+nXPC+nXPD;

	GiveXPToCreature(oPC,nReward);
	SetTime(GetTimeHour()+2,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
	SetLocalInt(OBJECT_SELF,"PCTALK",1);
}