#include "prc_class_const"
#include "prc_feat_const"

void main()
{
	object oPC = GetPCSpeaker();
	
	int nLevel = GetHitDice(oPC);
	
	int nClass = GetLevelByClass(CLASS_TYPE_DRAGON_DISCIPLE,oPC)	
				+GetLevelByClass(CLASS_TYPE_DRAGONFIRE_ADEPT,oPC)
				+GetLevelByClass(CLASS_TYPE_DRAGONSONG_LYRIST,oPC)
				+GetLevelByClass(CLASS_TYPE_INITIATE_DRACONIC,oPC)
				+GetLevelByClass(CLASS_TYPE_DRAGON_SHAMAN,oPC)
				+GetLevelByClass(CLASS_TYPE_DRAGON_DEVOTEE,oPC)
				+GetLevelByClass(CLASS_TYPE_DRAGONHEART_MAGE,oPC)
				+GetLevelByClass(CLASS_TYPE_DIAMOND_DRAGON,oPC);
	
	int nXPA = 140*nClass;
	int nXPB = (4000/nLevel)+d10(5);
	int nXPC = 1;

	if (GetHasFeat(FEAT_EPIC_WILD_SHAPE_DRAGON,oPC))
	nXPC += 500;

	if (GetHasFeat(FEAT_FAVORED_ENEMY_DRAGON,oPC))
	nXPC += 500;

	int nReward = nXPA+nXPB+nXPC;

	GiveXPToCreature(oPC,nReward);
	SetTime(GetTimeHour()+2,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
	SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
