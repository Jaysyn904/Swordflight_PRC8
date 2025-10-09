#include "prc_inc_util"

void main()
{
 /*object oPC=GetPCSpeaker();
 object oJump=GetObjectByTag("wp_zekcut001");

 SetLocalFloat(GetModule(),"MAINQUEST",1.0);
 AddJournalQuestEntry("j_pirate",10,oPC);
 SetCalendar(GetCalendarYear(),GetCalendarMonth(),GetCalendarDay()+10);
 AssignCommand(oPC,JumpToObject(oJump));*/

 object oPC=GetPCSpeaker();
 object oJump=GetObjectByTag("wp_valkpt002");
 object oNorab=GetObjectByTag("norab001");

 SetLocalFloat(GetModule(),"MAINQUEST",1.0);
 AddJournalQuestEntry("j_pirate",10,oPC);
 SetLocalInt(oNorab,"PCTALK",4);
 SetCalendar(GetCalendarYear(),GetCalendarMonth(),GetCalendarDay()+3);
 SetTime(22,0,0,0);
 PRCForceRest(oPC);
 PRCForceRest(GetObjectByTag("zarala001"));
 AssignCommand(oPC,JumpToObject(oJump));
 DelayCommand(3.5,AddJournalQuestEntry("j_pirateB",1,oPC));
 DelayCommand(3.5,FloatingTextStringOnCreature("After several days sailing, you are getting close to the Sword of Valkur's next target",oPC));
}
