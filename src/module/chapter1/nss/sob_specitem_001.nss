//Creates class-specific weapon enhancement rod in a placeable's inventory.
//Place in OnDeath and OnOpen slots.

#include "NW_O2_CONINCLUDE"
#include "prc_class_const"

void main()
{
	object oPC=GetLastOpener();
	int nAsc=GetAssociateType(oPC);
 
	int nPal = GetLevelByClass(CLASS_TYPE_PALADIN, oPC)
				+GetLevelByClass(CLASS_TYPE_SOLDIER_OF_LIGHT, oPC)
				+GetLevelByClass(CLASS_TYPE_KNIGHT_CHALICE, oPC)
				+GetLevelByClass(CLASS_TYPE_KNIGHT_MIDDLECIRCLE, oPC);
 
	int nClr = GetLevelByClass(CLASS_TYPE_CLERIC, oPC)
				+GetLevelByClass(CLASS_TYPE_ARCHIVIST, oPC)
				+GetLevelByClass(CLASS_TYPE_FAVOURED_SOUL, oPC)
				+GetLevelByClass(CLASS_TYPE_HEALER, oPC)
				+GetLevelByClass(CLASS_TYPE_SHAMAN, oPC);
				
	int nWild = GetLevelByClass(CLASS_TYPE_DRUID, oPC)
				+GetLevelByClass(CLASS_TYPE_SHAMAN, oPC)
				+GetLevelByClass(CLASS_TYPE_TOTEMIST, oPC)
				+GetLevelByClass(CLASS_TYPE_RANGER,oPC);
		   
	int nArc = GetLevelByClass(CLASS_TYPE_BARD,oPC)
				+GetLevelByClass(CLASS_TYPE_SORCERER,oPC)
				+GetLevelByClass(CLASS_TYPE_WIZARD,oPC)
				+GetLevelByClass(CLASS_TYPE_BEGUILER, oPC)
				+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER, oPC)
				+GetLevelByClass(CLASS_TYPE_DUSKBLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_WARLOCK, oPC)
				+GetLevelByClass(CLASS_TYPE_HEXBLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_WARMAGE, oPC); 
			 
	int nRnda=Random(2); //1
	int nRndb=Random(3); //2
	int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

	if (nAsc != ASSOCIATE_TYPE_NONE)
	{
		oPC=GetMaster(oPC);
	}

 //Multi-class PC can get rod appropriate to any of his classes, determined randomly.

	if (nDone==FALSE)
	{

		if (nPal >= 1 && nClr >= 1 && nWild >=1)
		{
			switch (nRndb)
			{
				case 0:
				CreateItemOnObject("palwprod001");
				break;

				case 1:
				CreateItemOnObject("clrwprod001");
				break;
				
				case 2:
				CreateItemOnObject("wildwprod001");
				//Just in case PC doesn't have a slashing weapon to benefit from Blade Thirst,
				//we create a sickle as well
				CreateItemOnObject("nw_wspsc001");
				break;
			}
		}

		else if (nPal >= 1 && nClr >= 1)
		{
			switch (nRnda)
			{
				case 0:
				CreateItemOnObject("palwprod001");
				break;

				case 1:
				CreateItemOnObject("clrwprod001");
				break;
			}
		}

		else if (nWild >= 1 && nClr >= 1)
		{
			switch (nRnda)
			{
				case 0:
				CreateItemOnObject("wildwprod001");
				CreateItemOnObject("nw_wspsc001");
				break;

				case 1:
				CreateItemOnObject("clrwprod001");
				break;
			}
		}

		else if (nPal >= 1 && nWild >= 1)
		{
			switch (nRnda)
			{
				case 0:
				CreateItemOnObject("palwprod001");
				break;

				case 1:
				CreateItemOnObject("wildwprod001");
				CreateItemOnObject("nw_wspsc001");
				break;
			}
		}

		else if (nPal >= 1)
		{
			CreateItemOnObject("palwprod001");
		}

		else if (nClr >= 1)
		{
			CreateItemOnObject("clrwprod001");
		}

		else if (nWild >= 1)
		{
			CreateItemOnObject("wildwprod001");
			CreateItemOnObject("nw_wspsc001");
		}

//PC with enough points in UMD to use one of these rods will get one.
		else if (GetHasSkill(SKILL_USE_MAGIC_DEVICE,oPC)
			  && GetSkillRank(SKILL_USE_MAGIC_DEVICE,oPC) >= 5)
		{
			switch (nRnda)
			{
				case 0:
				CreateItemOnObject("palwprod001");
				break;

				case 1:
				CreateItemOnObject("clrwprod001");
				break;
			}
		}

		else if (nArc >= 1)
		{
			CreateItemOnObject("x1_it_sparscr103",OBJECT_SELF,2); //Shield Scroll
			CreateItemOnObject("nw_it_sparscr101",OBJECT_SELF,2); //Endure Elements Scroll
			CreateItemOnObject("x2_it_sparscr105",OBJECT_SELF,5); //Magic Weapon Scroll
			CreateItemOnObject("x2_it_sparscr205",OBJECT_SELF,2); //Flame Weapon Scroll
		}

		else
		{
			CreateItemOnObject("x1_it_sparscr103",OBJECT_SELF,1); //Shield Scroll
			CreateItemOnObject("x2_it_sparscr105",OBJECT_SELF,1); //Magic Weapon Scroll
			CreateItemOnObject("nw_it_sparscr101",OBJECT_SELF,1); //Endure Elements Scroll
		}

		SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
	}
}