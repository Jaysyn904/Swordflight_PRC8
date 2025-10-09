//monkbook001
//Activated when the PC recovers the book "Meditations for Monks"
//Gives a Monk a one-time experience boost
//based on x2_it_example

#include "x2_inc_switches"
#include "prc_class_const"

void main()
{
	int nEvent =GetUserDefinedItemEventNumber();
	
    object oPC;
    object oItem;

    if (nEvent == X2_ITEM_EVENT_ACQUIRE)
    {
		oPC = GetModuleItemAcquiredBy();
		
        oItem = GetModuleItemAcquired();
		
        int nMonk = GetLevelByClass(CLASS_TYPE_MONK, oPC)
					+GetLevelByClass(CLASS_TYPE_SWORDSAGE, oPC)
					+GetLevelByClass(CLASS_TYPE_INITIATE_DRACONIC, oPC)
					+GetLevelByClass(CLASS_TYPE_RED_AVENGER, oPC)
					+GetLevelByClass(CLASS_TYPE_SACREDFIST, oPC)
					+GetLevelByClass(CLASS_TYPE_SHOU, oPC)
					+GetLevelByClass(CLASS_TYPE_HENSHIN_MYSTIC, oPC)
					+GetLevelByClass(CLASS_TYPE_DRUNKEN_MASTER, oPC)
					+GetLevelByClass(CLASS_TYPE_FIST_OF_ZUOKEN, oPC)
					+GetLevelByClass(CLASS_TYPE_ENLIGHTENEDFIST, oPC)
					+GetLevelByClass(CLASS_TYPE_FIST_DAL_QUOR, oPC)
					+GetLevelByClass(CLASS_TYPE_SOHEI, oPC);

		if (GetIsPC(oPC) && GetLocalInt(GetModule(),"MONKBOOK")==FALSE && nMonk >= 1)
		{
			SetLocalInt(GetModule(),"MONKBOOK",TRUE);
			GiveXPToCreature(oPC,100);
			FloatingTextStringOnCreature("You have found a source of knowledge about the monastic path.",oPC);
		}

	}
}