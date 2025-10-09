//Creates class-specific magical item in a placeable's inventory.
//Place in OnDeath and OnOpen slots.

#include "NW_O2_CONINCLUDE"
#include "prc_class_const"

float GetClericPercent(object oCleric)
 {
	int nLevel=GetHitDice(oCleric);
	int nCleric = GetLevelByClass(CLASS_TYPE_CLERIC, oCleric)
					+GetLevelByClass(CLASS_TYPE_ARCHIVIST, oCleric)
					+GetLevelByClass(CLASS_TYPE_FAVOURED_SOUL, oCleric)
					+GetLevelByClass(CLASS_TYPE_HEALER, oCleric)
					+GetLevelByClass(CLASS_TYPE_SHAMAN, oCleric);
	
	float fLevel=IntToFloat(nLevel);
	float fCleric=IntToFloat(nCleric);
	float fPercent=fCleric/fLevel;

	return fPercent;
 }

void main()
{
	object oPC = GetLastOpener();
	int nAsc = GetAssociateType(oPC);
	int nDone = GetLocalInt(OBJECT_SELF,"ONCEDONE");

	if (nAsc != ASSOCIATE_TYPE_NONE)
	{
		oPC = GetMaster(oPC);
	}

	int nClr = GetLevelByClass(CLASS_TYPE_CLERIC, oPC)
				+GetLevelByClass(CLASS_TYPE_ARCHIVIST, oPC)
				+GetLevelByClass(CLASS_TYPE_FAVOURED_SOUL, oPC)
				+GetLevelByClass(CLASS_TYPE_HEALER, oPC)
				+GetLevelByClass(CLASS_TYPE_SHAMAN, oPC);
 
	int nPal = GetLevelByClass(CLASS_TYPE_PALADIN, oPC)
				+GetLevelByClass(CLASS_TYPE_SOLDIER_OF_LIGHT, oPC)
				+GetLevelByClass(CLASS_TYPE_KNIGHT_CHALICE, oPC)
				+GetLevelByClass(CLASS_TYPE_KNIGHT_MIDDLECIRCLE, oPC);
 
	int nBlk = GetLevelByClass(CLASS_TYPE_BLACKGUARD, oPC)
				+GetLevelByClass(CLASS_TYPE_UR_PRIEST, oPC)
				+GetLevelByClass(CLASS_TYPE_OCULAR, oPC)
				+GetLevelByClass(CLASS_TYPE_BLIGHTER, oPC)
				+GetLevelByClass(CLASS_TYPE_PRC_EYE_OF_GRUUMSH, oPC)
				+GetLevelByClass(CLASS_TYPE_MASTER_OF_SHROUDS, oPC)
				+GetLevelByClass(CLASS_TYPE_ORCUS, oPC)
				+GetLevelByClass(CLASS_TYPE_BFZ, oPC)
				+GetLevelByClass(CLASS_TYPE_BLIGHTLORD, oPC);
		 
	int nAlign = GetAlignmentGoodEvil(oPC);

	if (nDone==FALSE)
	{
		if (nBlk+nClr >=1 && nAlign==ALIGNMENT_EVIL)
		{
			CreateItemOnObject("evilarmor002");
		}

		else if (nPal < 1 && GetClericPercent(oPC) > 0.50)
		{
			CreateItemOnObject("clericrobe002");
		}

		else if (nClr+nPal >= 1 && nAlign==ALIGNMENT_GOOD)
		{
			CreateItemOnObject("holyarmor002");
		}

		else if (nClr >= 1)
		{
			CreateItemOnObject("clericrobe002");
		}

		else
		{
			CreateItemOnObject("nw_maarcl068");  //Full Plate +2
		}

		if (nAlign==ALIGNMENT_EVIL)
		{
			CreateItemOnObject("divstrikewand002"); //Grim Wand of Battletide
		}

		else
		{
			CreateItemOnObject("divstrikewand001"); //Greater Wand of the Heavens
		}

		SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
	}
}