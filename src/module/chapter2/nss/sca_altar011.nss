#include "prc_class_const"

void main()
{
	object oPC=GetPCSpeaker();
	
	int nGood=GetGoodEvilValue(oPC);
	int nLaw=GetLawChaosValue(oPC);
	int nXP=GetLocalInt(OBJECT_SELF,"XPREWARD");
	int nXPA;

	if (nXP > 50)
	{
		SetLocalInt(OBJECT_SELF,"XPREWARD",nXP-50);
	}

	if (nGood >= 50)
	{
		nXPA=100-nGood;
	}

	else if (nGood < 50)
	{
		nXPA=(nGood-100)+100;
	}

 int nXPB=nXPA+nLaw;
 int nXPC;
	
	nXPC = 	GetLevelByClass(CLASS_TYPE_BARD, oPC)
			+GetLevelByClass(CLASS_TYPE_SORCERER, oPC)
			+GetLevelByClass(CLASS_TYPE_WIZARD, oPC)
			+GetLevelByClass(CLASS_TYPE_BEGUILER, oPC)
			+GetLevelByClass(CLASS_TYPE_WARLOCK, oPC)
			+GetLevelByClass(CLASS_TYPE_WARMAGE, oPC)
			+GetLevelByClass(CLASS_TYPE_CELEBRANT_SHARESS, oPC)
			+GetLevelByClass(CLASS_TYPE_CULTIST_SHATTERED_PEAK, oPC)
			+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER, oPC)
			+GetLevelByClass(CLASS_TYPE_TRUENECRO, oPC)
			+GetLevelByClass(CLASS_TYPE_DUSKBLADE, oPC)
			+GetLevelByClass(CLASS_TYPE_HARPER, oPC)
			+GetLevelByClass(CLASS_TYPE_HEXBLADE, oPC)
			+GetLevelByClass(CLASS_TYPE_KNIGHT_WEAVE, oPC)
			+GetLevelByClass(CLASS_TYPE_SHADOWLORD, oPC)
			+GetLevelByClass(CLASS_TYPE_SUBLIME_CHORD, oPC)
			+GetLevelByClass(CLASS_TYPE_SUEL_ARCHANAMACH, oPC)
			+GetLevelByClass(CLASS_TYPE_WARMAGE, oPC)
			+GetLevelByClass(CLASS_TYPE_ARCHMAGE, oPC)
			+GetLevelByClass(CLASS_TYPE_PALE_MASTER, oPC)
			+GetLevelByClass(CLASS_TYPE_FMM, oPC)
			+GetLevelByClass(CLASS_TYPE_ANIMA_MAGE, oPC)
			+GetLevelByClass(CLASS_TYPE_HARPERMAGE, oPC)
			+GetLevelByClass(CLASS_TYPE_RED_WIZARD, oPC)
			+GetLevelByClass(CLASS_TYPE_WILD_MAGE, oPC)
			+GetLevelByClass(CLASS_TYPE_ARCTRICK, oPC)
			+GetLevelByClass(CLASS_TYPE_BLOOD_MAGUS, oPC)
			+GetLevelByClass(CLASS_TYPE_ULTIMATE_MAGUS, oPC)
			+GetLevelByClass(CLASS_TYPE_HAVOC_MAGE, oPC)
			+GetLevelByClass(CLASS_TYPE_WAR_WIZARD_OF_CORMYR, oPC)
			+GetLevelByClass(CLASS_TYPE_RAGE_MAGE, oPC)
			+GetLevelByClass(CLASS_TYPE_FROST_MAGE, oPC)
			+GetLevelByClass(CLASS_TYPE_JADE_PHOENIX_MAGE, oPC)
			+GetLevelByClass(CLASS_TYPE_MYSTIC_THEURGE, oPC)
			+GetLevelByClass(CLASS_TYPE_SPELLSWORD, oPC)
			+GetLevelByClass(CLASS_TYPE_UNSEEN_SEER, oPC)
			+GetLevelByClass(CLASS_TYPE_ELDRITCH_KNIGHT, oPC)
			+GetLevelByClass(CLASS_TYPE_ELEMENTAL_SAVANT, oPC)
			+GetLevelByClass(CLASS_TYPE_CULTIST_SHATTERED_PEAK, oPC)
			+GetLevelByClass(CLASS_TYPE_ARCANE_DUELIST, oPC)
			+GetLevelByClass(CLASS_TYPE_ABJURANT_CHAMPION, oPC)
			+GetLevelByClass(CLASS_TYPE_OOZEMASTER, oPC)
			+GetLevelByClass(CLASS_TYPE_SPELLDANCER, oPC)
			+GetLevelByClass(CLASS_TYPE_WAYFARER_GUIDE, oPC)
			+GetLevelByClass(CLASS_TYPE_ALIENIST, oPC)
			+GetLevelByClass(CLASS_TYPE_BONDED_SUMMONNER, oPC)
			+GetLevelByClass(CLASS_TYPE_BLADESINGER, oPC)
			+GetLevelByClass(CLASS_TYPE_MAGEKILLER, oPC)
			+GetLevelByClass(CLASS_TYPE_ACOLYTE, oPC)
			+GetLevelByClass(CLASS_TYPE_SPELLDANCER, oPC)
			+GetLevelByClass(CLASS_TYPE_WAYFARER_GUIDE, oPC)
			+GetLevelByClass(CLASS_TYPE_SOULCASTER, oPC)
			+GetLevelByClass(CLASS_TYPE_NOCTUMANCER, oPC)
			+GetLevelByClass(CLASS_TYPE_DIABOLIST, oPC)
			+GetLevelByClass(CLASS_TYPE_MAESTER, oPC)
			+GetLevelByClass(CLASS_TYPE_MASTER_HARPER, oPC)
			+GetLevelByClass(CLASS_TYPE_THRALL_OF_GRAZZT_A, oPC)
			+GetLevelByClass(CLASS_TYPE_ENLIGHTENEDFIST, oPC)
			+GetLevelByClass(CLASS_TYPE_CEREBREMANCER, oPC)
			+GetLevelByClass(CLASS_TYPE_HAVOC_MAGE, oPC)
			+GetLevelByClass(CLASS_TYPE_DISCIPLE_OF_ASMODEUS, oPC)
			+GetLevelByClass(CLASS_TYPE_WAR_WIZARD_OF_CORMYR, oPC)
			+GetLevelByClass(CLASS_TYPE_TALON_OF_TIAMAT, oPC)
			+GetLevelByClass(CLASS_TYPE_FROST_MAGE, oPC)
			+GetLevelByClass(CLASS_TYPE_DRAGONHEART_MAGE, oPC);
			

	SendMessageToPC(oPC,"You have been granted increased knowledge and competence by Azuth.");
	GiveXPToCreature(oPC, nXP);
	
	SendMessageToPC(oPC,"Bonus XP based on extent of lawful neutrality:");
	GiveXPToCreature(oPC, nXPB);
 
	SendMessageToPC(oPC,"Bonus XP based on levels in arcane spellcasting classes:");
	GiveXPToCreature(oPC,nXPC*10);
 
	ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectVisualEffect(VFX_IMP_HOLY_AID), oPC);

	SetLocalInt(GetModule(),"AZUTHALTAR", TRUE);
	
	SetLocalInt(OBJECT_SELF,"PCTALK", 2);
}