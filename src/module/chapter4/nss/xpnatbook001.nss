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
		
		int nClass = GetLevelByClass(CLASS_TYPE_DRUID, oPC)
					+GetLevelByClass(CLASS_TYPE_RANGER, oPC)
					+GetLevelByClass(CLASS_TYPE_BARBARIAN, oPC)
					+GetLevelByClass(CLASS_TYPE_SHAMAN, oPC)	
					+GetLevelByClass(CLASS_TYPE_TOTEMIST, oPC)	
					+GetLevelByClass(CLASS_TYPE_TOTEM_RAGER, oPC)	
					+GetLevelByClass(CLASS_TYPE_HATHRAN, oPC)	
					+GetLevelByClass(CLASS_TYPE_STORMLORD, oPC)	
					+GetLevelByClass(CLASS_TYPE_PNP_SHIFTER, oPC)	
					+GetLevelByClass(CLASS_TYPE_SHIFTER, oPC)	
					+GetLevelByClass(CLASS_TYPE_BLACK_BLOOD_CULTIST, oPC)	
					+GetLevelByClass(CLASS_TYPE_JUSTICEWW, oPC)	
					+GetLevelByClass(CLASS_TYPE_WEREWOLF, oPC)	
					+GetLevelByClass(CLASS_TYPE_DEEPSTONE_SENTINEL, oPC)	
					+GetLevelByClass(CLASS_TYPE_BLOODCLAW_MASTER, oPC)	
					+GetLevelByClass(CLASS_TYPE_NENTYAR_HUNTER, oPC);					

		if (nClass >= 1)
		{
			GiveXPToCreature(oPC,(4400/nLevel));
			FloatingTextStringOnCreature("Your studies have provided you valuable knowledge, the equivalent of hard-earned adventuring experience.",oPC);
		}	

		else
		{
			GiveXPToCreature(oPC,(440/nLevel));
			FloatingTextStringOnCreature("While sometimes interesting, most of the information in this book is not really that relevant to an adventurer of your class.",oPC);
		}
	}
}