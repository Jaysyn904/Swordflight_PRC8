#include "prc_class_const"

void main()
{
	object oPC = GetPCSpeaker();
	int nLevel = GetHitDice(oPC);

	int nClass = GetLevelByClass(CLASS_TYPE_HARPER,oPC)
					+GetLevelByClass(CLASS_TYPE_HARPERMAGE,oPC)
					+GetLevelByClass(CLASS_TYPE_SPELLFIRE,oPC)
					+GetLevelByClass(CLASS_TYPE_MASTER_HARPER,oPC);
	
	int nClassB = GetLevelByClass(CLASS_TYPE_BARD,oPC)
					+GetLevelByClass(CLASS_TYPE_BEGUILER,oPC)
					+GetLevelByClass(CLASS_TYPE_SUBLIME_CHORD,oPC);				
	
	int nClassC = GetLevelByClass(CLASS_TYPE_ROGUE,oPC)
					+GetLevelByClass(CLASS_TYPE_NINJA,oPC)
					+GetLevelByClass(CLASS_TYPE_SCOUT,oPC)
					+GetLevelByClass(CLASS_TYPE_FACTOTUM,oPC)
					+GetLevelByClass(CLASS_TYPE_PSYCHIC_ROGUE,oPC)
					+GetLevelByClass(CLASS_TYPE_RANGER,oPC)
					+GetLevelByClass(CLASS_TYPE_SHADOWDANCER,oPC)
					+GetLevelByClass(CLASS_TYPE_ASSASSIN,oPC);

	int nXPA = 140*nClass;
	int nXPB = (4000/nLevel)+d10(5);
	int nXPC = (nClassB*20)+(nClassC*15);
	int nReward = nXPA+nXPB+nXPC;

	GiveXPToCreature(oPC,nReward);
	SetTime(GetTimeHour()+2,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
	SetLocalInt(OBJECT_SELF,"PCTALK",1);
}