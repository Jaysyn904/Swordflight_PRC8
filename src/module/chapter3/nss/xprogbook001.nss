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
	
		int nClass = GetLevelByClass(CLASS_TYPE_ROGUE, oPC)  
					+GetLevelByClass(CLASS_TYPE_NINJA, oPC)
					+GetLevelByClass(CLASS_TYPE_SCOUT, oPC)
					+GetLevelByClass(CLASS_TYPE_BEGUILER, oPC)
					+GetLevelByClass(CLASS_TYPE_FACTOTUM, oPC)
					+GetLevelByClass(CLASS_TYPE_PSYCHIC_ROGUE, oPC)
					+GetLevelByClass(CLASS_TYPE_ASSASSIN, oPC)
					+GetLevelByClass(CLASS_TYPE_SHADOWDANCER, oPC)
					+GetLevelByClass(CLASS_TYPE_ARCTRICK, oPC)
					+GetLevelByClass(CLASS_TYPE_NINJA_SPY, oPC)
					+GetLevelByClass(CLASS_TYPE_NIGHTSHADE, oPC)
					+GetLevelByClass(CLASS_TYPE_SHADOWBLADE, oPC)
					+GetLevelByClass(CLASS_TYPE_BFZ, oPC)
					+GetLevelByClass(CLASS_TYPE_GHOST_FACED_KILLER, oPC)
					+GetLevelByClass(CLASS_TYPE_SHADOW_SUN_NINJA, oPC)
					+GetLevelByClass(CLASS_TYPE_SHADOWMIND, oPC)
					+GetLevelByClass(CLASS_TYPE_SLAYER_OF_DOMIEL, oPC)
					+GetLevelByClass(CLASS_TYPE_HANDOTWM, oPC)
					+GetLevelByClass(CLASS_TYPE_SHADOW_THIEF_AMN, oPC)
					+GetLevelByClass(CLASS_TYPE_SHADOWBANE_INQUISITOR, oPC)
					+GetLevelByClass(CLASS_TYPE_SHADOWBANE_STALKER, oPC)			
					+GetLevelByClass(CLASS_TYPE_UNSEEN_SEER, oPC)
					+GetLevelByClass(CLASS_TYPE_SHADOWLORD, oPC)
					+GetLevelByClass(CLASS_TYPE_SHADOWSMITH, oPC);

		if (nClass >= 1)
		{
			GiveXPToCreature(oPC,(2600/nLevel));
			FloatingTextStringOnCreature("Your studies have provided you valuable knowledge, the equivalent of hard-earned adventuring experience.",oPC);
		}

		else
		{
			GiveXPToCreature(oPC,(260/nLevel));
			FloatingTextStringOnCreature("While sometimes interesting, most of the information in this book is not really that relevant to an adventurer of your class.",oPC);
		}
	}
}