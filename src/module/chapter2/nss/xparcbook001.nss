//Script gives experience upon reading of book.
//Lower level players get more XP.

#include "x2_inc_switches"
#include "prc_class_const"

void main()
{
	object oPC;
	object oItem;
	
	int nEvent = GetUserDefinedItemEventNumber();

	if (nEvent ==  X2_ITEM_EVENT_ACTIVATE)
	{
		oPC   = GetItemActivator();
		oItem = GetItemActivated();
		
		int nLevel = GetHitDice(oPC);
		
		int nWiz = GetLevelByClass(CLASS_TYPE_WIZARD, oPC);
		
		int nArc = GetLevelByClass(CLASS_TYPE_WIZARD, oPC)
					+GetLevelByClass(CLASS_TYPE_BARD, oPC)
					+GetLevelByClass(CLASS_TYPE_SORCERER, oPC)	 
					+GetLevelByClass(CLASS_TYPE_BEGUILER, oPC)
					+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER, oPC)
					+GetLevelByClass(CLASS_TYPE_DUSKBLADE, oPC)
					+GetLevelByClass(CLASS_TYPE_HEXBLADE, oPC)
					+GetLevelByClass(CLASS_TYPE_WARMAGE, oPC)
					+GetLevelByClass(CLASS_TYPE_WARLOCK, oPC)
					+GetLevelByClass(CLASS_TYPE_DRAGONFIRE_ADEPT, oPC)
					+GetLevelByClass(CLASS_TYPE_SHADOWCASTER, oPC);
  
		int nUmd=GetSkillRank(SKILL_USE_MAGIC_DEVICE,oPC,TRUE);

			if (nWiz >= 1)
			{
				GiveXPToCreature(oPC,(2600/nLevel)); //1120 /2000
				FloatingTextStringOnCreature("You read the book, which provides you valuable knowledge, the equivalent of hard-earned experience.",oPC);
			}

			else if (nArc >= 1)
			{
				GiveXPToCreature(oPC,(2400/nLevel)); //960 /1820
				FloatingTextStringOnCreature("You read the book, which provides you valuable knowledge, the equivalent of hard-earned experience.",oPC);
			}

			else if (GetHasSkill(SKILL_USE_MAGIC_DEVICE,oPC))
			{
				GiveXPToCreature(oPC,((260+(nUmd*12))/nLevel)); //200+(nUmd*8) /240+(nUmd*10)
				FloatingTextStringOnCreature("You read the book, but, not being an arcane spellcaster, you find much of it irrevlevant or incomprehensible.",oPC);
			}

			else
			{
				GiveXPToCreature(oPC,(240/nLevel)); //160 /200
				FloatingTextStringOnCreature("You read the book, but, not being an arcane spellcaster, you find most of it irrevlevant or incomprehensible.",oPC);
			}

			CreateItemOnObject("nw_it_sparscr102",oPC); //Protection from Alignment scroll
			CreateItemOnObject("nw_it_sparscr201",oPC); //Resist Elements scroll
			CreateItemOnObject("nw_it_sparscr301",oPC); //Dispel Magic scroll
			CreateItemOnObject("nw_it_sparscr401",oPC); //Minor Globe of Invulnerability scroll
	}
}