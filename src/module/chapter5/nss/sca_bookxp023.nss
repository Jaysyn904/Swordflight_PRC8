#include "prc_class_const"

void main()
{
	object oPC = GetPCSpeaker();
	int nLevel = GetHitDice(oPC);

	int nClass = GetLevelByClass(CLASS_TYPE_BLACKGUARD,oPC);
	
	int nClassB = GetLevelByClass(CLASS_TYPE_PALADIN,oPC)
					+GetLevelByClass(CLASS_TYPE_SOHEI,oPC)
					+GetLevelByClass(CLASS_TYPE_DIVINE_CHAMPION,oPC);
	
	int nClassD = GetLevelByClass(CLASS_TYPE_CLERIC,oPC)
					+GetLevelByClass(CLASS_TYPE_ARCHIVIST,oPC)
					+GetLevelByClass(CLASS_TYPE_FAVOURED_SOUL,oPC)
					+GetLevelByClass(CLASS_TYPE_HEALER,oPC);
	
	int nClassE = GetLevelByClass(CLASS_TYPE_DRUID,oPC)
					+GetLevelByClass(CLASS_TYPE_RANGER,oPC)
					+GetLevelByClass(CLASS_TYPE_SHAMAN,oPC)
					+GetLevelByClass(CLASS_TYPE_TOTEMIST,oPC);

	int nXPA = 140*nClass;
	int nXPB = (4000/nLevel)+d10(5);
	int nXPC = (nClassB*25)+(nClassD*20)+(nClassE*15);
	int nReward = nXPA+nXPB+nXPC;

	GiveXPToCreature(oPC,nReward);
	SetTime(GetTimeHour()+2,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
	SetLocalInt(OBJECT_SELF,"ONCEDONE2",TRUE);

	if (GetLocalInt(OBJECT_SELF,"ONCEDONE") == TRUE)
	SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
