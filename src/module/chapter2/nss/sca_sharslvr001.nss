void main()
{
 object oPC=GetPCSpeaker();
 object oSlave=GetObjectByTag("sharslave001");
 int nXP=GetJournalQuestExperience("j_sharslave");
 int nEvil=100-GetGoodEvilValue(oPC);

 BlackScreen(oPC);
 SetPlotFlag(oSlave,FALSE);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDeath(),oSlave);
 GiveXPToCreature(oPC,nXP);
 SendMessageToPC(oPC,"Bonus XP based on degree of evil:");
 GiveXPToCreature(oPC,nEvil);
 DelayCommand(2.0,FadeFromBlack(oPC,FADE_SPEED_MEDIUM));
}
