#include "prc_class_const"

void main()
{
	object oPC=GetPCSpeaker();
 
	int nLevel=GetHitDice(oPC);
	int nClass = GetLevelByClass(CLASS_TYPE_MONK, oPC)
			+$GetLevelByClass(CLASS_TYPE_SWORDSAGE, oPC)
			+$GetLevelByClass(CLASS_TYPE_SOHEI, oPC);

	int nJXP=GetJournalQuestExperience("j_monk");
	int nXP=(1000+(nClass*nJXP))/nLevel;

	FadeToBlack(oPC,FADE_SPEED_FAST);
	SetTime(GetTimeHour()+2,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
	GiveXPToCreature(oPC,nXP);
	DelayCommand(2.0,FadeFromBlack(oPC,FADE_SPEED_SLOW));
}
