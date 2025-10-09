//Creates class-specific magical item in a placeable's inventory.
//Place in OnDeath and OnOpen slots.

#include "NW_O2_CONINCLUDE"
#include "prc_class_const"

void main()
{
	object oPC=GetLastOpener();
	int nAsc=GetAssociateType(oPC);
	int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

	if (nAsc != ASSOCIATE_TYPE_NONE)
	{
		oPC = GetMaster(oPC);
	}

	int nBrd = GetLevelByClass(CLASS_TYPE_BARD, oPC);
	
	int nWiz = GetLevelByClass(CLASS_TYPE_WIZARD, oPC);
	
	int nSor = GetLevelByClass(CLASS_TYPE_SORCERER, oPC)
				+GetLevelByClass(CLASS_TYPE_BEGUILER, oPC)
				+GetLevelByClass(CLASS_TYPE_WARLOCK, oPC)
				+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER, oPC)
				+GetLevelByClass(CLASS_TYPE_DUSKBLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_HEXBLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_WARMAGE, oPC); 

	if (nDone==FALSE)
	{
		if (nBrd >= nWiz && nBrd >= nSor)
		{
			CreateItemOnObject("bardarmor002");
			CreateItemOnObject("bardgloves002");
		}

		else if (nWiz >= nSor && nWiz >= nBrd)
		{
			CreateItemOnObject("wizrobe001");
		}

		else if (nSor > 1)
		{
			CreateItemOnObject("sorcrobe002");
		}

		else
		{
			CreateItemOnObject("nw_mcloth014");
		}

		SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
	}
}