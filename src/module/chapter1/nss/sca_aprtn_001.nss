#include "prc_inc_util"

void main ()
{
 object oPC=GetPCSpeaker();
 object oZar=GetNearestObjectByTag("zarala001");
 effect eSnore=EffectVisualEffect(VFX_IMP_SLEEP);

 BlackScreen(oPC);
 ActionPauseConversation();

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eSnore,oPC);
 PRCForceRest(oPC);
 PRCForceRest(oZar);
 SetLocalInt(OBJECT_SELF,"RESTDONE",2);
 RemoveJournalQuestEntry("j_rest",oPC);
 SetTime(GetTimeHour()+6,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());

 DelayCommand(5.0,ActionResumeConversation());
 DelayCommand(5.0,FadeFromBlack(oPC,FADE_SPEED_SLOW));
}
