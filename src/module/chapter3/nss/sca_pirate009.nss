#include "prc_inc_util"

void main()
{
 object oPC=GetPCSpeaker();
 object oJump=GetObjectByTag("wp_zekcut001");
 int nLevel=GetHitDice(oPC);
 int nXP=16000;

 if (nLevel < 17)
  nXP=48000;

 else if (nLevel < 18)
  nXP=32000;

 int nReward=nXP/nLevel;

 SetLocalFloat(GetModule(),"MAINQUEST",2.0);
 AddJournalQuestEntry("j_pirateB",11,oPC);
 SetCalendar(GetCalendarYear(),GetCalendarMonth(),GetCalendarDay()+10);
 PRCForceRest(oPC);
 PRCForceRest(GetObjectByTag("zarala001"));
 AssignCommand(oPC,JumpToObject(oJump));
 SendMessageToPC(oPC,"You have escaped from Calimshan and completed a stint as a Pirate Hunter.");
 GiveXPToCreature(oPC,nReward+d100());
}
