void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_evilarmy");
 object oMod=GetModule();
 object oBaseArea=GetObjectByTag("mirforest001");

 GiveXPToCreature(oPC,nXP/2);
 CreateItemOnObject("militarypaper001",oPC);
 SetLocalInt(oMod,"MAINQUEST",1);
 SetLocalInt(oMod,"GOBLINQUEST",2);
 AddJournalQuestEntry("j_mirgob",6,oPC);
 AddJournalQuestEntry("j_evilarmy",2,oPC);
 AmbientSoundChangeDay(oBaseArea,50);
 AmbientSoundChangeNight(oBaseArea,54);
 MusicBackgroundChangeDay(oBaseArea,TRACK_FORESTDAY2);
 MusicBackgroundChangeNight(oBaseArea,TRACK_FORESTNIGHT);
 MusicBattleChange(oBaseArea,TRACK_BATTLE_FOREST2);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
