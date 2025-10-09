#include "prc_class_const"

void main()
{
	object oPC = GetPCSpeaker();
	int nLevel = GetHitDice(oPC);

	int nFighter = GetLevelByClass(CLASS_TYPE_FIGHTER,oPC)
				+GetLevelByClass(CLASS_TYPE_KNIGHT,oPC)
				+GetLevelByClass(CLASS_TYPE_SAMURAI,oPC)
				+GetLevelByClass(CLASS_TYPE_CW_SAMURAI,oPC)
				+GetLevelByClass(CLASS_TYPE_SWASHBUCKLER,oPC)+1;

	int nCombat = GetLevelByClass(CLASS_TYPE_BARBARIAN,oPC)
				+GetLevelByClass(CLASS_TYPE_PALADIN,oPC)
				+GetLevelByClass(CLASS_TYPE_RANGER,oPC)
				+GetLevelByClass(CLASS_TYPE_BLACKGUARD,oPC)
				+GetLevelByClass(CLASS_TYPE_DIVINE_CHAMPION,oPC)
				+GetLevelByClass(CLASS_TYPE_DWARVEN_DEFENDER,oPC)
				+GetLevelByClass(CLASS_TYPE_WEAPON_MASTER,oPC)
				+GetLevelByClass(CLASS_TYPE_PURPLE_DRAGON_KNIGHT,oPC)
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
				+GetLevelByClass(CLASS_TYPE_BATTLESMITH,oPC)
				+GetLevelByClass(CLASS_TYPE_ARCANE_ARCHER,oPC)
				+GetLevelByClass(CLASS_TYPE_PEERLESS,oPC)
				+GetLevelByClass(CLASS_TYPE_ORDER_BOW_INITIATE,oPC)
				+GetLevelByClass(CLASS_TYPE_HALFLING_WARSLINGER,oPC)+1;
			 
			 
	int nMonk = GetLevelByClass(CLASS_TYPE_MONK,oPC)
				+GetLevelByClass(CLASS_TYPE_SWORDSAGE,oPC)
				+GetLevelByClass(CLASS_TYPE_SOHEI,oPC)
				+GetLevelByClass(CLASS_TYPE_INITIATE_DRACONIC,oPC)
				+GetLevelByClass(CLASS_TYPE_RED_AVENGER,oPC)
				+GetLevelByClass(CLASS_TYPE_SACREDFIST,oPC)
				+GetLevelByClass(CLASS_TYPE_SHOU,oPC)
				+GetLevelByClass(CLASS_TYPE_HENSHIN_MYSTIC,oPC)
				+GetLevelByClass(CLASS_TYPE_DRUNKEN_MASTER,oPC)
				+GetLevelByClass(CLASS_TYPE_FIST_OF_ZUOKEN,oPC)
				+GetLevelByClass(CLASS_TYPE_ENLIGHTENEDFIST,oPC)
				+GetLevelByClass(CLASS_TYPE_FIST_DAL_QUOR,oPC)+1;

	int nXP=(1200+(nFighter*550)+(nCombat*500)+(nMonk*375))/nLevel; //800,400,360,220 & 1200,450,400,300

	FadeToBlack(oPC);
	SendMessageToPC(oPC,"You have spent some time training.");
	GiveXPToCreature(oPC,nXP);
	SetTime(GetTimeHour()+1,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
	DelayCommand(1.5,FadeFromBlack(oPC,FADE_SPEED_SLOW));
}
