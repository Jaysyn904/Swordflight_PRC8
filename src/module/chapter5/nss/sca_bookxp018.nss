#include "prc_class_const"

void main()
{
	object oPC = GetPCSpeaker();
	int nLevel = GetHitDice(oPC);

	int nClass = GetLevelByClass(CLASS_TYPE_PURPLE_DRAGON_KNIGHT,oPC)
				+GetLevelByClass(CLASS_TYPE_KNIGHT,oPC);

	
	int nClassB = GetLevelByClass(CLASS_TYPE_PALADIN,oPC)	
					+GetLevelByClass(CLASS_TYPE_DIVINE_CHAMPION,oPC)
					+GetLevelByClass(CLASS_TYPE_DWARVEN_DEFENDER,oPC)								
					+GetLevelByClass(CLASS_TYPE_SAMURAI,oPC)
					+GetLevelByClass(CLASS_TYPE_CW_SAMURAI,oPC)
					+GetLevelByClass(CLASS_TYPE_IAIJUTSU_MASTER,oPC)
					+GetLevelByClass(CLASS_TYPE_SOHEI,oPC);

	int nXPA = 140*nClass;
	int nXPB = (4000/nLevel)+d10(5);
	int nXPC = (nClassB*20);
	int nReward = nXPA+nXPB+nXPC;

	GiveXPToCreature(oPC,nReward);
	SetTime(GetTimeHour()+2,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
	SetLocalInt(OBJECT_SELF,"PCTALK",2);
}