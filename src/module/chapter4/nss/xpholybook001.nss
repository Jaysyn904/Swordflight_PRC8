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
		int nLevel = GetHitDice(oPC);
		
		int nClass = GetLevelByClass(CLASS_TYPE_CLERIC,oPC)
					+GetLevelByClass(CLASS_TYPE_ARCHIVIST, oPC)
					+GetLevelByClass(CLASS_TYPE_FAVOURED_SOUL, oPC)
					+GetLevelByClass(CLASS_TYPE_HEALER, oPC)
					+GetLevelByClass(CLASS_TYPE_PALADIN, oPC)
					+GetLevelByClass(CLASS_TYPE_SHAMAN, oPC)
					+GetLevelByClass(CLASS_TYPE_SOHEI, oPC)
					+GetLevelByClass(CLASS_TYPE_BLACKGUARD, oPC)
					+GetLevelByClass(CLASS_TYPE_CONTEMPLATIVE, oPC)
					+GetLevelByClass(CLASS_TYPE_MYSTIC_THEURGE, oPC)
					+GetLevelByClass(CLASS_TYPE_ELEMENTAL_SAVANT, oPC)
					+GetLevelByClass(CLASS_TYPE_HIEROPHANT, oPC)
					+GetLevelByClass(CLASS_TYPE_STORMLORD, oPC)
					+GetLevelByClass(CLASS_TYPE_HEARTWARDER, oPC)
					+GetLevelByClass(CLASS_TYPE_OOZEMASTER, oPC)
					+GetLevelByClass(CLASS_TYPE_SOLDIER_OF_LIGHT, oPC)
					+GetLevelByClass(CLASS_TYPE_SAPPHIRE_HIERARCH, oPC)
					+GetLevelByClass(CLASS_TYPE_BONDED_SUMMONNER, oPC)
					+GetLevelByClass(CLASS_TYPE_TEMPUS, oPC)
					+GetLevelByClass(CLASS_TYPE_UR_PRIEST, oPC)
					+GetLevelByClass(CLASS_TYPE_SACREDPURIFIER, oPC)
					+GetLevelByClass(CLASS_TYPE_OCULAR, oPC)
					+GetLevelByClass(CLASS_TYPE_WARPRIEST, oPC)
					+GetLevelByClass(CLASS_TYPE_KNIGHT_CHALICE, oPC)
					+GetLevelByClass(CLASS_TYPE_FISTRAZIEL, oPC)
					+GetLevelByClass(CLASS_TYPE_VASSAL, oPC)
					+GetLevelByClass(CLASS_TYPE_SACREDFIST, oPC)
					+GetLevelByClass(CLASS_TYPE_MIGHTY_CONTENDER_KORD, oPC)
					+GetLevelByClass(CLASS_TYPE_RUNECASTER, oPC)
					+GetLevelByClass(CLASS_TYPE_BLIGHTLORD, oPC)
					+GetLevelByClass(CLASS_TYPE_TRUENECRO, oPC)
					+GetLevelByClass(CLASS_TYPE_ORCUS, oPC)
					+GetLevelByClass(CLASS_TYPE_BFZ, oPC)
					+GetLevelByClass(CLASS_TYPE_KNIGHT_MIDDLECIRCLE, oPC)
					+GetLevelByClass(CLASS_TYPE_COMBAT_MEDIC, oPC)
					+GetLevelByClass(CLASS_TYPE_OLLAM, oPC)
					+GetLevelByClass(CLASS_TYPE_HOSPITALER, oPC)
					+GetLevelByClass(CLASS_TYPE_MASTER_OF_SHROUDS, oPC)
					+GetLevelByClass(CLASS_TYPE_MASTER_HARPER, oPC)
					+GetLevelByClass(CLASS_TYPE_PRC_EYE_OF_GRUUMSH, oPC)
					+GetLevelByClass(CLASS_TYPE_ELDRITCH_DISCIPLE, oPC)
					+GetLevelByClass(CLASS_TYPE_RUBY_VINDICATOR, oPC)
					+GetLevelByClass(CLASS_TYPE_MORNINGLORD, oPC)
					+GetLevelByClass(CLASS_TYPE_SLAYER_OF_DOMIEL, oPC)
					+GetLevelByClass(CLASS_TYPE_PSYCHIC_THEURGE, oPC)
					+GetLevelByClass(CLASS_TYPE_SKULLCLAN_HUNTER, oPC)
					+GetLevelByClass(CLASS_TYPE_BRIMSTONE_SPEAKER, oPC)
					+GetLevelByClass(CLASS_TYPE_SWIFT_WING, oPC);
					+GetLevelByClass(CLASS_TYPE_MONK,oPC); 

		if (nClass >= 1)
		{
			GiveXPToCreature(oPC,(2600/nLevel)); //1120 /2000
			FloatingTextStringOnCreature("Your studies have provided you valuable knowledge, the equivalent of hard-earned adventuring experience.",oPC);
		}

		else
		{
			GiveXPToCreature(oPC,(260/nLevel)); //160 /200
			FloatingTextStringOnCreature("While sometimes interesting, most of the information in this book is not really that relevant to an adventurer of your class.",oPC);
		}
	}
}