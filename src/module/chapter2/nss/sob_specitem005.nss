//Creates class-specific magical item in a placeable's inventory.
//Place in OnDeath and OnOpen slots.
//For Reference:
//Cure Serious Wounds: X2_IT_SPDVSCR308
//Summon Creature III: NW_IT_SPARSCR306
//Cure Critical Wounds: X2_IT_SPDVSCR402
//Summon Creature V: NW_IT_SPARSCR510

#include "NW_O2_CONINCLUDE"
#include "prc_class_const"

void main()
{
	object oPC = GetLastOpener();
	
	int nAsc = GetAssociateType(oPC);
	int nDone = GetLocalInt(OBJECT_SELF,"ONCEDONE");

	if (nAsc != ASSOCIATE_TYPE_NONE)
	{
		oPC=GetMaster(oPC);
	}

	int nBrb = GetLevelByClass(CLASS_TYPE_BARBARIAN, oPC);
				+GetLevelByClass(CLASS_TYPE_BLACK_BLOOD_CULTIST, oPC)
				+GetLevelByClass(CLASS_TYPE_RUNESCARRED, oPC)
				+GetLevelByClass(CLASS_TYPE_TOTEM_RAGER, oPC)
				+GetLevelByClass(CLASS_TYPE_FRE_BERSERKER, oPC)
				+GetLevelByClass(CLASS_TYPE_FROSTRAGER, oPC);
 
	int nDrd = GetLevelByClass(CLASS_TYPE_DRUID,oPC)
				+GetLevelByClass(CLASS_TYPE_SHAMAN, oPC)
				+GetLevelByClass(CLASS_TYPE_TOTEMIST, oPC)
				+GetLevelByClass(CLASS_TYPE_HATHRAN, oPC);
 
	int nRng = GetLevelByClass(CLASS_TYPE_RANGER,oPC) 
				+GetLevelByClass(CLASS_TYPE_TOTEM_RAGER, oPC)
				+GetLevelByClass(CLASS_TYPE_STORMLORD, oPC)
				+GetLevelByClass(CLASS_TYPE_PNP_SHIFTER, oPC)
				+GetLevelByClass(CLASS_TYPE_SHIFTER, oPC)
				+GetLevelByClass(CLASS_TYPE_BLACK_BLOOD_CULTIST, oPC)
				+GetLevelByClass(CLASS_TYPE_JUSTICEWW, oPC)
				+GetLevelByClass(CLASS_TYPE_WEREWOLF, oPC)
				+GetLevelByClass(CLASS_TYPE_BLOODCLAW_MASTER, oPC)
				+GetLevelByClass(CLASS_TYPE_NENTYAR_HUNTER, oPC);

	if (nDone==FALSE)
	{
		if (nDrd >= 1)
		{
			CreateItemOnObject("x2_it_spdvscr402");
			CreateItemOnObject("nw_it_sparscr510");
		}

		else
		{
			CreateItemOnObject("x2_it_spdvscr308");
			CreateItemOnObject("nw_it_sparscr306");
		}

		if (nRng >=1)
		{
			CreateItemOnObject("rngarmor002");
			CreateItemOnObject("holysymbol002");
			CreateItemOnObject("wildwprod002");
			CreateItemOnObject("flameberry001");
			CreateItemOnObject("iceberry001");
		}

		else if (nDrd >= 1)
		{
			CreateItemOnObject("drdarmor001");
			CreateItemOnObject("holysymbol002");
			CreateItemOnObject("wildwprod002");
			CreateItemOnObject("flameberry001");
			CreateItemOnObject("iceberry001");
		}

		else if (nBrb >= 1)
		{
			CreateItemOnObject("brbicarmor002");
			CreateItemOnObject("toughamulet002");
			CreateItemOnObject("royalwillring002");
			CreateItemOnObject("earthsummon001");
			CreateItemOnObject("watersummon001");
		}

		else
		{
			CreateItemOnObject("nw_maarcl070");  //Hide Armor +2
		}

		SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
	}
}