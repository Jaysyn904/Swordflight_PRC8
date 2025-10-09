#include "prc_class_const"

void main()
{
	object oEnter = GetEnteringObject();
	int nLevel = GetHitDice(oEnter);
	int nReward=60/nLevel;
	int nMonk = GetLevelByClass(CLASS_TYPE_MONK, oEnter)
				+GetLevelByClass(CLASS_TYPE_SWORDSAGE, oEnter)
				+GetLevelByClass(CLASS_TYPE_INITIATE_DRACONIC, oEnter)
				+GetLevelByClass(CLASS_TYPE_RED_AVENGER, oEnter)
				+GetLevelByClass(CLASS_TYPE_SACREDFIST, oEnter)
				+GetLevelByClass(CLASS_TYPE_SHOU, oEnter)
				+GetLevelByClass(CLASS_TYPE_HENSHIN_MYSTIC, oEnter)
				+GetLevelByClass(CLASS_TYPE_DRUNKEN_MASTER, oEnter)
				+GetLevelByClass(CLASS_TYPE_FIST_OF_ZUOKEN, oEnter)
				+GetLevelByClass(CLASS_TYPE_ENLIGHTENEDFIST, oEnter)
				+GetLevelByClass(CLASS_TYPE_FIST_DAL_QUOR, oEnter)
				+GetLevelByClass(CLASS_TYPE_SOHEI, oEnter);
				
	object oPile=GetObjectByTag("banditbook001");

	if (GetIsPC(oEnter) && !GetIsPossessedFamiliar(oEnter) && GetLocalInt(OBJECT_SELF,"PCDONE")==FALSE)
	{
		FloatingTextStringOnCreature("You have tracked the bandits back to their base.",oEnter);
		GiveXPToCreature(oEnter,nReward);
		AddJournalQuestEntry("j_guard",5,oEnter);

		if (nMonk >= 1)
		{
			CreateItemOnObject("monkbook001",oPile);
		}

		SetLocalInt(OBJECT_SELF,"PCDONE",TRUE);
	}
	
}