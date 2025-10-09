#include "prc_class_const"

void main()
{
	object oPC=GetPCSpeaker();
	
	int nLevel = GetHitDice(oPC);
	
	int nArcA;
	nArcA = GetLevelByClass(CLASS_TYPE_WIZARD, oPC)
			+GetLevelByClass(CLASS_TYPE_CULTIST_SHATTERED_PEAK, oPC)
			+GetLevelByClass(CLASS_TYPE_SHADOWLORD, oPC)
			+GetLevelByClass(CLASS_TYPE_PALEMASTER, oPC)
			+GetLevelByClass(CLASS_TYPE_ARCHMAGE, oPC);

	
	int nArcB;
	nArcB = GetLevelByClass(CLASS_TYPE_BARD, oPC)
			+GetLevelByClass(CLASS_TYPE_SORCERER, oPC)
			+GetLevelByClass(CLASS_TYPE_HARPER, oPC)
			+GetLevelByClass(CLASS_TYPE_ASSASSIN, oPC)
			+GetLevelByClass(CLASS_TYPE_WARLOCK, oPC)
			+GetLevelByClass(CLASS_TYPE_HEXBLADE, oPC)
			+GetLevelByClass(CLASS_TYPE_DUSKBLADE, oPC)
			+GetLevelByClass(CLASS_TYPE_CELEBRANT_SHARESS, oPC)
			+GetLevelByClass(CLASS_TYPE_BEGUILER, oPC)
			+GetLevelByClass(CLASS_TYPE_SUBLIME_CHORD, oPC)
			+GetLevelByClass(CLASS_TYPE_KNIGHT_WEAVE, oPC)
			+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER, oPC)
			+GetLevelByClass(CLASS_TYPE_SUEL_ARCHANAMACH, oPC)
			+GetLevelByClass(CLASS_TYPE_WARMAGE, oPC);	

	int nJournalXP=GetJournalQuestExperience("j_zatlab");
	int nXPWiz=nArcA*(nJournalXP+(nJournalXP/5));
	int nXPSor=nArcB*(nJournalXP+(nJournalXP/10));
	int nXP=nXPWiz+nXPSor+1600; //1500

	GiveXPToCreature(oPC,nXP/nLevel);
	SetTime(GetTimeHour()+2,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
	SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}