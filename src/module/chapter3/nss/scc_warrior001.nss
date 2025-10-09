//Checks to see if PC belongs to a Warrior Class.
//Option to exclude Arcane Archers and/or Monks as counting by setting a variable on the object conversed with.

#include "prc_class_const"

int StartingConditional()
{
	object oPC = GetPCSpeaker();
	
	int nClass;
	int nArcher = GetLocalInt(OBJECT_SELF,"NOARCHER");
	int nMonk = GetLocalInt(OBJECT_SELF,"NOMONK");

	nClass = GetLevelByClass(CLASS_TYPE_FIGHTER,oPC)
				+GetLevelByClass(CLASS_TYPE_DIVINE_CHAMPION,oPC)
				+GetLevelByClass(CLASS_TYPE_DWARVEN_DEFENDER,oPC)
				+GetLevelByClass(CLASS_TYPE_WEAPON_MASTER,oPC)
				+GetLevelByClass(CLASS_TYPE_PURPLE_DRAGON_KNIGHT,oPC)  
				+GetLevelByClass(CLASS_TYPE_KNIGHT_SACRED_SEAL, oPC)
				+GetLevelByClass(CLASS_TYPE_SERENE_GUARDIAN, oPC)
				+GetLevelByClass(CLASS_TYPE_SAMURAI, oPC)
				+GetLevelByClass(CLASS_TYPE_MARSHAL, oPC)
				+GetLevelByClass(CLASS_TYPE_SWASHBUCKLER, oPC)
				+GetLevelByClass(CLASS_TYPE_FORSAKER, oPC)
				+GetLevelByClass(CLASS_TYPE_DUELIST, oPC)
				+GetLevelByClass(CLASS_TYPE_RED_AVENGER, oPC)
				+GetLevelByClass(CLASS_TYPE_COC, oPC)
				+GetLevelByClass(CLASS_TYPE_JUDICATOR, oPC)
				+GetLevelByClass(CLASS_TYPE_SPINEMELD_WARRIOR, oPC)
				+GetLevelByClass(CLASS_TYPE_LEGENDARY_DREADNOUGHT, oPC)
				+GetLevelByClass(CLASS_TYPE_IAIJUTSU_MASTER, oPC)
				+GetLevelByClass(CLASS_TYPE_CW_SAMURAI, oPC)
				+GetLevelByClass(CLASS_TYPE_RAVAGER, oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOWBLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_SOULKNIFE, oPC)
				+GetLevelByClass(CLASS_TYPE_THAYAN_KNIGHT, oPC)
				+GetLevelByClass(CLASS_TYPE_INCANDESCENT_CHAMPION, oPC)
				+GetLevelByClass(CLASS_TYPE_SHOU, oPC)
				+GetLevelByClass(CLASS_TYPE_SHINING_BLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_TEMPEST, oPC)
				+GetLevelByClass(CLASS_TYPE_ORC_WARLORD, oPC)
				+GetLevelByClass(CLASS_TYPE_GHOST_FACED_KILLER, oPC)
				+GetLevelByClass(CLASS_TYPE_MASTER_OF_NINE, oPC)
				+GetLevelByClass(CLASS_TYPE_ETERNAL_BLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_INCARNUM_BLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_WARCHIEF, oPC)
				+GetLevelByClass(CLASS_TYPE_CRUSADER, oPC)
				+GetLevelByClass(CLASS_TYPE_WARBLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_KNIGHT, oPC)
				+GetLevelByClass(CLASS_TYPE_BATTLESMITH, oPC);
				
	if (nClass >=1)
		return TRUE;
				
	if (GetLevelByClass(CLASS_TYPE_ARCANE_ARCHER, oPC)
		+GetLevelByClass(CLASS_TYPE_PEERLESS, oPC)
		+GetLevelByClass(CLASS_TYPE_ORDER_BOW_INITIATE, oPC)
		+GetLevelByClass(CLASS_TYPE_HALFLING_WARSLINGER, oPC) >= 1 && nArcher == FALSE)
			return TRUE;

	if (GetLevelByClass(CLASS_TYPE_MONK, oPC)
		+GetLevelByClass(CLASS_TYPE_SWORDSAGE, oPC)
		+GetLevelByClass(CLASS_TYPE_SOHEI, oPC)
		+GetLevelByClass(CLASS_TYPE_INITIATE_DRACONIC, oPC)
		+GetLevelByClass(CLASS_TYPE_RED_AVENGER, oPC)
		+GetLevelByClass(CLASS_TYPE_SACREDFIST, oPC)
		+GetLevelByClass(CLASS_TYPE_SHOU, oPC)
		+GetLevelByClass(CLASS_TYPE_HENSHIN_MYSTIC, oPC)
		+GetLevelByClass(CLASS_TYPE_DRUNKEN_MASTER, oPC)
		+GetLevelByClass(CLASS_TYPE_FIST_OF_ZUOKEN, oPC)
		+GetLevelByClass(CLASS_TYPE_ENLIGHTENEDFIST, oPC)
		+GetLevelByClass(CLASS_TYPE_FIST_DAL_QUOR, oPC) >= 1 && nMonk == FALSE)
			return TRUE;

 return FALSE;
}
