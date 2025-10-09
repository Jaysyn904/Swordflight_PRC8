void main()
{
 object oPC=GetPCSpeaker();
 object oZar=GetObjectByTag("zarala001");
 effect eSong=EffectVisualEffect(VFX_DUR_BARD_SONG);
 int nXP=GetJournalQuestExperience("j_perform");
 int nReward=(nXP/4)*3;
 object oStenTwo=GetObjectByTag("stenrift102");

 FadeToBlack(oPC);
 DelayCommand(1.0,ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSong,oZar,2.0));
 DelayCommand(1.0,ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSong,oPC,2.0));
 GiveXPToCreature(oPC,nReward);
 DelayCommand(1.0,FadeFromBlack(oPC,FADE_SPEED_SLOW));
 SetTime(GetTimeHour()+2,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
 SetLocalInt(oStenTwo,"PERFORM",2);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
