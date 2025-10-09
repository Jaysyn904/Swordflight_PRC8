#include "prc_class_const"

void main()
{
	object oPC = GetPCSpeaker();
	int nLevel = GetHitDice(oPC);
	
	int nClass = GetLevelByClass(CLASS_TYPE_BARBARIAN,oPC);
	
	int nClassB = GetLevelByClass(CLASS_TYPE_DRUID,oPC)
				+GetLevelByClass(CLASS_TYPE_RANGER,oPC)
				+GetLevelByClass(CLASS_TYPE_SHAMAN,oPC)
				+GetLevelByClass(CLASS_TYPE_TOTEMIST,oPC);				
	
	int nXPA = 120*nClass;
	int nXPB = (4000/nLevel)+d10(5);
	int nXPC = (nClassB*20);
	int nReward = nXPA+nXPB+nXPC;

	GiveXPToCreature(oPC,nReward);
	SetTime(GetTimeHour()+2,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
	SetLocalInt(OBJECT_SELF,"PCTALK",1);
}