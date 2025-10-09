#include "prc_class_const"
#include "prc_feat_const"

void main()
{
	object oPC = GetPCSpeaker();
	int nLevel = GetHitDice(oPC);
	
	int nClass = GetLevelByClass(CLASS_TYPE_SHIFTER,oPC)
					+GetLevelByClass(CLASS_TYPE_PNP_SHIFTER,oPC)
					+GetLevelByClass(CLASS_TYPE_WEREWOLF,oPC);
					
	int nClassB = GetLevelByClass(CLASS_TYPE_DRUID,oPC);
					+GetLevelByClass(CLASS_TYPE_RANGER,oPC)
					+GetLevelByClass(CLASS_TYPE_PNP_SHIFTER,oPC)
					+GetLevelByClass(CLASS_TYPE_ARCHIVIST,oPC)
					+GetLevelByClass(CLASS_TYPE_HEXBLADE,oPC)
					+GetLevelByClass(CLASS_TYPE_SHAMAN,oPC);
					
	int nClassC = GetLevelByClass(CLASS_TYPE_WIZARD,oPC);
					+GetLevelByClass(CLASS_TYPE_SORCERER,oPC)
					+GetLevelByClass(CLASS_TYPE_WARLOCK,oPC)
					+GetLevelByClass(CLASS_TYPE_INITIATE_DRACONIC,oPC)	
					+GetLevelByClass(CLASS_TYPE_NINJA_SPY,oPC)	
					+GetLevelByClass(CLASS_TYPE_SUEL_ARCHANAMACH,oPC)	
					+GetLevelByClass(CLASS_TYPE_BONDED_SUMMONNER,oPC)					
					+GetLevelByClass(CLASS_TYPE_SUBLIME_CHORD,oPC);					
					
	int nXPA = 140*nClass;
	int nXPB = (4000/nLevel)+d10(5);
	int nXPC = (nClassB*30)+(nClassC*10);
	int nXPD = 1;
	
	if (GetHasFeat(312,oPC))  //:: Animal Domain Power
	nXPD += 400;
	
	int nReward = nXPA+nXPB+nXPC+nXPD;

	GiveXPToCreature(oPC,nReward);
	SetTime(GetTimeHour()+2,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
	SetLocalInt(OBJECT_SELF,"PCTALK",1);
}