void main()
{
 object oPC=GetPCSpeaker();
 object oAnvil=GetNearestObjectByTag("anvil001");
 int nXP=GetJournalQuestExperience("j_anvil");

 BlackScreen(oPC);
 ActionPauseConversation();

 GiveGoldToCreature(oPC,75);
 GiveXPToCreature(oPC,nXP/4);
 SetTime(GetTimeHour()+4,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 SetLocalInt(OBJECT_SELF,"SMITHING",1);
 SetLocalInt(oAnvil,"PCTALK",1);

 DelayCommand(3.0,FadeFromBlack(oPC,FADE_SPEED_SLOW));
 DelayCommand(3.0,ActionResumeConversation());
}
