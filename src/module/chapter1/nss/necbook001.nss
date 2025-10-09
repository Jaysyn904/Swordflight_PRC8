//necbook001
//Activated when the PC recovers the Necromantic Manual
//Gives Arcane Spellcaster a one-time experience boost
//based on x2_it_example

#include "x2_inc_switches"
#include "prc_class_const"

void main()
{
    int nEvent = GetUserDefinedItemEventNumber();
    object oPC;
    object oItem;

    if (nEvent == X2_ITEM_EVENT_ACQUIRE)
    {
        oPC = GetModuleItemAcquiredBy();
        oItem = GetModuleItemAcquired();
		
        int nMageA = GetLevelByClass(CLASS_TYPE_WIZARD,oPC)
					+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER, oPC) 
					+GetLevelByClass(CLASS_TYPE_TRUENECRO, oPC) 
					+GetLevelByClass(CLASS_TYPE_PALE_MASTER, oPC); 
		

        int nMageB = GetLevelByClass(CLASS_TYPE_BARD, oPC) 
					+GetLevelByClass(CLASS_TYPE_SORCERER, oPC)
					+GetLevelByClass(CLASS_TYPE_DRAGONDISCIPLE, oPC)
					+GetLevelByClass(CLASS_TYPE_DRAGON_DISCIPLE, oPC)
					+GetLevelByClass(CLASS_TYPE_WARLOCK, oPC)
					+GetLevelByClass(CLASS_TYPE_CELEBRANT_SHARESS, oPC)
					+GetLevelByClass(CLASS_TYPE_CULTIST_SHATTERED_PEAK, oPC)
					+GetLevelByClass(CLASS_TYPE_TRUENECRO, oPC)
					+GetLevelByClass(CLASS_TYPE_HARPER, oPC)
					+GetLevelByClass(CLASS_TYPE_KNIGHT_WEAVE, oPC)
					+GetLevelByClass(CLASS_TYPE_SHADOWLORD, oPC)
					+GetLevelByClass(CLASS_TYPE_SUBLIME_CHORD, oPC)
					+GetLevelByClass(CLASS_TYPE_SUEL_ARCHANAMACH, oPC)
					+GetLevelByClass(CLASS_TYPE_ARCHMAGE, oPC)
					+GetLevelByClass(CLASS_TYPE_PALE_MASTER, oPC)
					+GetLevelByClass(CLASS_TYPE_PALEMASTER, oPC)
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
					+GetLevelByClass(CLASS_TYPE_DRAGONHEART_MAGE, oPC)
					+GetLevelByClass(CLASS_TYPE_BEGUILER, oPC)
					+GetLevelByClass(CLASS_TYPE_DUSKBLADE, oPC)
					+GetLevelByClass(CLASS_TYPE_HEXBLADE, oPC)
					+GetLevelByClass(CLASS_TYPE_WARMAGE, oPC);

		if (GetIsPC(oPC) && GetLocalInt(GetModule(),"ARCBOOK") < 1 && nMageA >= 1)
		{
			SetLocalInt(GetModule(),"ARCBOOK",1);
			//Give a little extra XP to Wizards who rely more on books and scholarship.
			GiveXPToCreature(oPC,200);
			FloatingTextStringOnCreature("You have found a source of arcane necromantic knowledge.",oPC);
		}

		else if (GetIsPC(oPC) && GetLocalInt(GetModule(),"ARCBOOK") < 1 && nMageB >= 1)
		{
			SetLocalInt(GetModule(),"ARCBOOK",1);
			GiveXPToCreature(oPC,100);
			FloatingTextStringOnCreature("You have found a source of arcane necromantic knowledge.",oPC);
		}
	}
}