//Script gives experience upon reading of book.
//Lower level players get more XP.

#include "x2_inc_switches"
#include "prc_class_const"

void main()
{
	int nEvent =GetUserDefinedItemEventNumber();
	
	object oPC;
	object oItem;

	if (nEvent ==  X2_ITEM_EVENT_ACTIVATE)
	{
		oPC   = GetItemActivator();
		oItem = GetItemActivated();
		int nLevel=GetHitDice(oPC);
	
		int nClassA = GetLevelByClass(CLASS_TYPE_FIGHTER, oPC);
		int nClassB = GetLevelByClass(CLASS_TYPE_WEAPON_MASTER, oPC);
		int nClassC = GetLevelByClass(CLASS_TYPE_PALADIN, oPC);
		int nClassD = GetLevelByClass(CLASS_TYPE_DIVINE_CHAMPION, oPC);
		int nClassE = GetLevelByClass(CLASS_TYPE_DWARVEN_DEFENDER, oPC);
		int nClassF = GetLevelByClass(CLASS_TYPE_BARBARIAN, oPC);
		int nClassG = GetLevelByClass(CLASS_TYPE_RANGER, oPC);
		int nClassH = GetLevelByClass(CLASS_TYPE_ARCANE_ARCHER, oPC);
		int nClassI = GetLevelByClass(CLASS_TYPE_BLACKGUARD, oPC);
		int nClassJ = GetLevelByClass(CLASS_TYPE_PURPLE_DRAGON_KNIGHT, oPC); 
		int nClassK = GetLevelByClass(CLASS_TYPE_KNIGHT_SACRED_SEAL, oPC);
		int nClassL = GetLevelByClass(CLASS_TYPE_REAPING_MAULER, oPC);
		int nClassM = GetLevelByClass(CLASS_TYPE_SERENE_GUARDIAN, oPC);
		int nClassN = GetLevelByClass(CLASS_TYPE_SAMURAI, oPC);
		int nClassO = GetLevelByClass(CLASS_TYPE_MARSHAL, oPC);
		int nClassP = GetLevelByClass(CLASS_TYPE_SWASHBUCKLER, oPC);
		int nClassQ = GetLevelByClass(CLASS_TYPE_FORSAKER, oPC);
		int nClassR = GetLevelByClass(CLASS_TYPE_DUELIST, oPC);
		int nClassS = GetLevelByClass(CLASS_TYPE_RED_AVENGER, oPC);
		int nClassT = GetLevelByClass(CLASS_TYPE_COC, oPC);
		int nClassU = GetLevelByClass(CLASS_TYPE_JUDICATOR, oPC);
		int nClassV = GetLevelByClass(CLASS_TYPE_SPINEMELD_WARRIOR, oPC);
		int nClassW = GetLevelByClass(CLASS_TYPE_LEGENDARY_DREADNOUGHT, oPC);
		int nClassX = GetLevelByClass(CLASS_TYPE_IAIJUTSU_MASTER, oPC);
		int nClassY = GetLevelByClass(CLASS_TYPE_CW_SAMURAI, oPC);
		int nClassZ = GetLevelByClass(CLASS_TYPE_RAVAGER, oPC);
		int nClass1 = GetLevelByClass(CLASS_TYPE_SHADOWBLADE, oPC);
		int nClass2 = GetLevelByClass(CLASS_TYPE_SOULKNIFE, oPC);
		int nClass3 = GetLevelByClass(CLASS_TYPE_THAYAN_KNIGHT, oPC);
		int nClass4 = GetLevelByClass(CLASS_TYPE_INCANDESCENT_CHAMPION, oPC);
		int nClass5 = GetLevelByClass(CLASS_TYPE_LASHER, oPC);
		int nClass6 = GetLevelByClass(CLASS_TYPE_ORDER_BOW_INITIATE, oPC);
		int nClass7 = GetLevelByClass(CLASS_TYPE_SHOU, oPC);
		int nClass8 = GetLevelByClass(CLASS_TYPE_SHINING_BLADE, oPC);
		int nClass9 = GetLevelByClass(CLASS_TYPE_HALFLING_WARSLINGER, oPC);
		int nClass10 = GetLevelByClass(CLASS_TYPE_TEMPEST, oPC);
		int nClass11 = GetLevelByClass(CLASS_TYPE_ORC_WARLORD, oPC);
		int nClass12 = GetLevelByClass(CLASS_TYPE_GHOST_FACED_KILLER, oPC);
		int nClass13 = GetLevelByClass(CLASS_TYPE_BLOODCLAW_MASTER, oPC);
		int nClass14 = GetLevelByClass(CLASS_TYPE_MASTER_OF_NINE, oPC);
		int nClass15 = GetLevelByClass(CLASS_TYPE_ETERNAL_BLADE, oPC);
		int nClass16 = GetLevelByClass(CLASS_TYPE_INCARNUM_BLADE, oPC);
		int nClass17 = GetLevelByClass(CLASS_TYPE_WARCHIEF, oPC);
		int nClass18 = GetLevelByClass(CLASS_TYPE_CRUSADER, oPC);
		int nClass19 = GetLevelByClass(CLASS_TYPE_WARBLADE, oPC);
		int nClass20 = GetLevelByClass(CLASS_TYPE_KNIGHT, oPC);
		int nClass21 = GetLevelByClass(CLASS_TYPE_WARFORGED_JUGGERNAUT, oPC);
		int nClass22 = GetLevelByClass(CLASS_TYPE_BATTLESMITH, oPC);
		int nClass23 = GetLevelByClass(CLASS_TYPE_PYROKINETICIST, oPC);

	if (nClassA+nClassB+nClass19+nClassW>= 1)
	{
		GiveXPToCreature(oPC,(4600/nLevel)); //1200 /2200
		FloatingTextStringOnCreature("Your studies have provided you valuable knowledge, the equivalent of hard-earned adventuring experience.",oPC);
	}

	else if 
	(	
		nClassC+nClassD+nClassE+nClassF+nClassG+nClassH+nClassI+nClassJ+nClassK+nClassL+nClassM+nClassN+nClassO+nClassP+nClassQ+nClassR+nClassS+nClassT
		+nClassU+nClassV+nClassW+nClassX+nClassY+nClassZ+nClass1+nClass2+nClass3+nClass4+nClass5+nClass6+nClass7+nClass8+nClass9+nClass10+nClass11+nClass12
		+nClass13+nClass14+nClass15+nClass16+nClass17+nClass18+nClass19+nClass20+nClass21+nClass22+nClass23	>= 1
	)
	
		{
			GiveXPToCreature(oPC,(4000/nLevel)); //600 /960
			FloatingTextStringOnCreature("Your studies have provided you valuable knowledge, the equivalent of hard-earned adventuring experience.",oPC);
		}

		else
		{
			GiveXPToCreature(oPC,(400/nLevel)); //160/200
			FloatingTextStringOnCreature("While sometimes interesting, most of the information in this book is not really that relevant to an adventurer like you.",oPC);
		}
	}
}
