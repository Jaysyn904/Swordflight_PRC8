#include "prc_class_const"

void main()
{
	object oPC = GetPCSpeaker();
	int nLevel = GetHitDice(oPC);
	
	int nClass = GetLevelByClass(CLASS_TYPE_MONK,oPC)
				+GetLevelByClass(CLASS_TYPE_SWORDSAGE,oPC)
				+GetLevelByClass(CLASS_TYPE_SOHEI,oPC);
	
	int nXPA = 135*nClass;
	int nXPB = (4000/nLevel)+d10(5);
	int nXPC = 10;

	if (nClass < 1 && GetHasFeat(FEAT_IMPROVED_UNARMED_STRIKE,oPC))
	nXPC = 1000;

	int nReward = nXPA+nXPB+nXPC;

	GiveXPToCreature(oPC,nReward);
	SetTime(GetTimeHour()+2,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
	SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
