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
		oPC=GetItemActivator();
		oItem=GetItemActivated();
	
		int nLevel=GetHitDice(oPC);


		int nArcA = GetLevelByClass(CLASS_TYPE_WIZARD, oPC)
					+GetLevelByClass(CLASS_TYPE_PALEMASTER,oPC);
					
		int nArcB = GetLevelByClass(CLASS_TYPE_BARD, oPC)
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
	
	int nXP=(nArcA*333)+(nArcB*300)+(nUmd*12)+1600; //(nUmd*10)+1500

	GiveXPToCreature(oPC,nXP/nLevel);
	FloatingTextStringOnCreature("You read the book, which provides you valuable knowledge, the equivalent of hard-earned experience.",oPC);
	}
}