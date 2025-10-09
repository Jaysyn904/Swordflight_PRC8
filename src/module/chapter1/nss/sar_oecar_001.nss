//#include "x2_inc_cutscenep"

void main()
{
 object oEnter=GetEnteringObject();

 if (GetIsPC(oEnter) && GetLocalInt(GetModule(),"CARAVAN") < 1)
  {
   SetCommandable(FALSE,oEnter);
   BlackScreen(oEnter);
   SetCalendar(GetCalendarYear(),GetCalendarMonth(),GetCalendarDay()+3);
   AssignCommand(oEnter,ClearAllActions(TRUE));
   AssignCommand(GetObjectByTag("Saman01"),ClearAllActions(TRUE));
   AssignCommand(GetObjectByTag("Saman01"),ActionStartConversation(oEnter));
   SetLocalInt(GetModule(),"CARAVAN",1);
   //DelayCommand(8.0,FadeFromBlack(oEnter));
  }
}
