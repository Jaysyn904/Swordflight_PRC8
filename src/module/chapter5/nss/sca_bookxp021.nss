#include "prc_class_const"

void main()
{
	object oPC = GetPCSpeaker();
	int nLevel = GetHitDice(oPC);
	
	int nClass = GetLevelByClass(CLASS_TYPE_DWARVEN_DEFENDER,oPC);
	
	int nClassB = GetLevelByClass(CLASS_TYPE_PURPLE_DRAGON_KNIGHT,oPC)
					+GetLevelByClass(CLASS_TYPE_PALADIN,oPC)
					+GetLevelByClass(CLASS_TYPE_DIVINE_CHAMPION,oPC)
					+GetLevelByClass(CLASS_TYPE_BLACKGUARD,oPC)
					+GetLevelByClass(CLASS_TYPE_MARSHAL,oPC)
					+GetLevelByClass(CLASS_TYPE_CRUSADER,oPC)
					+GetLevelByClass(CLASS_TYPE_SOULKNIFE,oPC)
					+GetLevelByClass(CLASS_TYPE_WARBLADE,oPC)
					+GetLevelByClass(CLASS_TYPE_PSYWAR,oPC)				
					+GetLevelByClass(CLASS_TYPE_REAPING_MAULER,oPC)
					+GetLevelByClass(CLASS_TYPE_SERENE_GUARDIAN,oPC)
					+GetLevelByClass(CLASS_TYPE_BATTLERAGER,oPC)
					+GetLevelByClass(CLASS_TYPE_FORSAKER,oPC)
					+GetLevelByClass(CLASS_TYPE_DUELIST,oPC)
					+GetLevelByClass(CLASS_TYPE_COC,oPC)
					+GetLevelByClass(CLASS_TYPE_JUDICATOR,oPC)
					+GetLevelByClass(CLASS_TYPE_SPINEMELD_WARRIOR,oPC)
					+GetLevelByClass(CLASS_TYPE_LEGENDARY_DREADNOUGHT,oPC)
					+GetLevelByClass(CLASS_TYPE_IAIJUTSU_MASTER,oPC)
					+GetLevelByClass(CLASS_TYPE_DISPATER,oPC)
					+GetLevelByClass(CLASS_TYPE_RAVAGER,oPC)
					+GetLevelByClass(CLASS_TYPE_THAYAN_KNIGHT,oPC)
					+GetLevelByClass(CLASS_TYPE_HEXTOR,oPC)
					+GetLevelByClass(CLASS_TYPE_LASHER,oPC)
					+GetLevelByClass(CLASS_TYPE_SHOU,oPC)
					+GetLevelByClass(CLASS_TYPE_SHINING_BLADE,oPC)
					+GetLevelByClass(CLASS_TYPE_TEMPEST,oPC)
					+GetLevelByClass(CLASS_TYPE_FOE_HUNTER,oPC)
					+GetLevelByClass(CLASS_TYPE_ORC_WARLORD,oPC)
					+GetLevelByClass(CLASS_TYPE_GHOST_FACED_KILLER,oPC)
					+GetLevelByClass(CLASS_TYPE_MASTER_OF_NINE,oPC)
					+GetLevelByClass(CLASS_TYPE_ETERNAL_BLADE,oPC)
					+GetLevelByClass(CLASS_TYPE_INCARNUM_BLADE,oPC)
					+GetLevelByClass(CLASS_TYPE_PYROKINETICIST,oPC)
					+GetLevelByClass(CLASS_TYPE_WARCHIEF,oPC)
					+GetLevelByClass(CLASS_TYPE_WARMIND,oPC)					
					+GetLevelByClass(CLASS_TYPE_SANCTIFIED_MIND,oPC)
					+GetLevelByClass(CLASS_TYPE_WARFORGED_JUGGERNAUT,oPC)
					+GetLevelByClass(CLASS_TYPE_BATTLESMITH,oPC);
	
	int nClassF = GetLevelByClass(CLASS_TYPE_RANGER,oPC);
					+GetLevelByClass(CLASS_TYPE_FIGHTER,oPC);
					+GetLevelByClass(CLASS_TYPE_WEAPON_MASTER,oPC);
	
	int nClassI = GetLevelByClass(CLASS_TYPE_BARBARIAN,oPC)
					+GetLevelByClass(CLASS_TYPE_BATTLERAGER,oPC)
					+GetLevelByClass(CLASS_TYPE_CELEBRANT_SHARESS,oPC)
					+GetLevelByClass(CLASS_TYPE_BLACK_BLOOD_CULTIST,oPC)
					+GetLevelByClass(CLASS_TYPE_RUNESCARRED,oPC)
					+GetLevelByClass(CLASS_TYPE_TOTEM_RAGER,oPC)
					+GetLevelByClass(CLASS_TYPE_FRE_BERSERKER,oPC)
					+GetLevelByClass(CLASS_TYPE_FROSTRAGER,oPC);
	
	int nXPA = 130*nClass;
	int nXPB = (4000/nLevel)+d10(5);
	int nXPC = (nClassB*25)+(nClassF*20)+(nClassI*15);
	int nReward = nXPA+nXPB+nXPC;

	GiveXPToCreature(oPC,nReward);
	SetTime(GetTimeHour()+2,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
	SetLocalInt(OBJECT_SELF,"PCTALK",1);
}