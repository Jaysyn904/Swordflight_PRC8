#include "prc_class_const"

void main()
{
	object oPC = GetPCSpeaker();
	int nLevel = GetHitDice(oPC);
	
	int nClass = GetLevelByClass(CLASS_TYPE_SHADOWDANCER,oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOW_ADEPT,oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOWLORD,oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOWSMITH,oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOWBANE_INQUISITOR,oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOWBANE_STALKER,oPC)
				+GetLevelByClass(CLASS_TYPE_UMBRAL_DISCIPLE,oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOWLORD,oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOWCASTER,oPC)
				+GetLevelByClass(CLASS_TYPE_CHILD_OF_NIGHT,oPC)
				+GetLevelByClass(CLASS_TYPE_MASTER_OF_SHADOW,oPC)
				+GetLevelByClass(CLASS_TYPE_NOCTUMANCER,oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOWBLADE,oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOWMIND,oPC)
				+GetLevelByClass(CLASS_TYPE_CRINTI_SHADOW_MARAUDER,oPC);
	
	int nClassB = GetLevelByClass(CLASS_TYPE_ASSASSIN,oPC)	
					+GetLevelByClass(CLASS_TYPE_NINJA_SPY,oPC)
					+GetLevelByClass(CLASS_TYPE_NIGHTSHADE,oPC)
					+GetLevelByClass(CLASS_TYPE_GHOST_FACED_KILLER,oPC)
					+GetLevelByClass(CLASS_TYPE_SHADOW_SUN_NINJA,oPC)
					+GetLevelByClass(CLASS_TYPE_SLAYER_OF_DOMIEL,oPC)
					+GetLevelByClass(CLASS_TYPE_HANDOTWM,oPC)
					+GetLevelByClass(CLASS_TYPE_SHADOW_THIEF_AMN,oPC)
					+GetLevelByClass(CLASS_TYPE_UNSEEN_SEER,oPC);
	
	int nClassC = GetLevelByClass(CLASS_TYPE_BARD,oPC)
				+GetLevelByClass(CLASS_TYPE_BEGUILER,oPC)
				+GetLevelByClass(CLASS_TYPE_FACTOTUM,oPC)
				+GetLevelByClass(CLASS_TYPE_PSYCHIC_ROGUE,oPC);
	
	int nClassD = GetLevelByClass(CLASS_TYPE_ROGUE,oPC)
					+GetLevelByClass(CLASS_TYPE_NINJA,oPC)
					+GetLevelByClass(CLASS_TYPE_SCOUT,oPC);
	
	int nClassE = GetLevelByClass(CLASS_TYPE_HARPER,oPC)
					+GetLevelByClass(CLASS_TYPE_HARPERMAGE,oPC)
					+GetLevelByClass(CLASS_TYPE_RANGER,oPC)
					+GetLevelByClass(CLASS_TYPE_SPELLFIRE,oPC)
					+GetLevelByClass(CLASS_TYPE_MASTER_HARPER,oPC);	
	
	int nClassG = GetLevelByClass(CLASS_TYPE_WIZARD,oPC)
					+GetLevelByClass(CLASS_TYPE_SORCERER,oPC);
					+GetLevelByClass(CLASS_TYPE_BEGUILER,oPC)
					+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER,oPC)
					+GetLevelByClass(CLASS_TYPE_DUSKBLADE,oPC)
					+GetLevelByClass(CLASS_TYPE_HEXBLADE,oPC)
					+GetLevelByClass(CLASS_TYPE_WARMAGE,oPC)
					+GetLevelByClass(CLASS_TYPE_WARLOCK,oPC)
					+GetLevelByClass(CLASS_TYPE_DRAGONFIRE_ADEPT,oPC);
	
	int nXPA = 140*nClass;
	int nXPB = (4000/nLevel)+d10(5);
	int nXPC = (nClassB*30)+(nClassC*25)+(nClassD*20)+(nClassE*15)+(nClassG*10);
	int nReward = nXPA+nXPB+nXPC;

	GiveXPToCreature(oPC,nReward);
	SetTime(GetTimeHour()+2,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
	SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
	//SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
