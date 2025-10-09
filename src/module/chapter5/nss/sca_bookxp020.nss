#include "prc_class_const"

void main()
{
	object oPC = GetPCSpeaker();
	int nLevel = GetHitDice(oPC);
	
	int nClass = GetLevelByClass(CLASS_TYPE_DIVINE_CHAMPION,oPC)	
				+GetLevelByClass(CLASS_TYPE_CONTEMPLATIVE,oPC)
				+GetLevelByClass(CLASS_TYPE_HEARTWARDER,oPC)
				+GetLevelByClass(CLASS_TYPE_SOLDIER_OF_LIGHT,oPC)
				+GetLevelByClass(CLASS_TYPE_SACREDPURIFIER,oPC)
				+GetLevelByClass(CLASS_TYPE_KNIGHT_CHALICE,oPC)
				+GetLevelByClass(CLASS_TYPE_FISTRAZIEL,oPC)
				+GetLevelByClass(CLASS_TYPE_VASSAL,oPC)
				+GetLevelByClass(CLASS_TYPE_MORNINGLORD,oPC)
				+GetLevelByClass(CLASS_TYPE_SLAYER_OF_DOMIEL,oPC)
				+GetLevelByClass(CLASS_TYPE_SKULLCLAN_HUNTER,oPC)
				+GetLevelByClass(CLASS_TYPE_BRIMSTONE_SPEAKER,oPC)
				+GetLevelByClass(CLASS_TYPE_SWIFT_WING,oPC);
	
	int nClassB = GetLevelByClass(CLASS_TYPE_BLACKGUARD,oPC)
					+GetLevelByClass(CLASS_TYPE_SOHEI,oPC)
					+GetLevelByClass(CLASS_TYPE_PALADIN,oPC);
	
	int nClassD = GetLevelByClass(CLASS_TYPE_CLERIC,oPC)	
					+GetLevelByClass(CLASS_TYPE_ARCHIVIST,oPC)
					+GetLevelByClass(CLASS_TYPE_FAVOURED_SOUL,oPC)
					+GetLevelByClass(CLASS_TYPE_HEALER,oPC);
	
	int nClassE = GetLevelByClass(CLASS_TYPE_DRUID,oPC)	
					+GetLevelByClass(CLASS_TYPE_RANGER,oPC)
					+GetLevelByClass(CLASS_TYPE_SHAMAN,oPC)
					+GetLevelByClass(CLASS_TYPE_JUSTICEWW,oPC)
					+GetLevelByClass(CLASS_TYPE_HATHRAN,oPC)
					+GetLevelByClass(CLASS_TYPE_TOTEMIST,oPC);
	
	int nXPA = 140*nClass;
	int nXPB = (4000/nLevel)+d10(5);
	int nXPC = (nClassB*25)+(nClassD*20)+(nClassE*15);
	int nReward = nXPA+nXPB+nXPC;

	GiveXPToCreature(oPC,nReward);
	SetTime(GetTimeHour()+2,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
	SetLocalInt(OBJECT_SELF,"PCTALK",1);
}