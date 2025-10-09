#include "prc_class_const"

void main()
{
 object oPC=GetPCSpeaker();
 int nLevel=GetHitDice(oPC);
 int nMonk = GetLevelByClass(CLASS_TYPE_MONK, oPC)
			+GetLevelByClass(CLASS_TYPE_SWORDSAGE, oPC)
			+GetLevelByClass(CLASS_TYPE_SOHEI, oPC);
			
 int nXP=(2200+(nMonk*600))/nLevel;

 FadeToBlack(oPC);
 SendMessageToPC(oPC,"You have spent some time training.");
 GiveXPToCreature(oPC,nXP);
 AdjustAlignment(oPC,ALIGNMENT_LAWFUL,1);
 SetTime(GetTimeHour()+3,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
 DelayCommand(1.5,FadeFromBlack(oPC,FADE_SPEED_SLOW));
}
